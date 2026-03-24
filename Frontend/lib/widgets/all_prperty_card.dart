import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:your_property/models/property.dart';

import '../notifier/auth_notifier.dart';
import '../notifier/likes__property_notifier.dart';
import '../notifier/saved_properties_notifier.dart';
import '../providers/property_provider.dart';
import '../screens/bottomnav_screens/messages_screen.dart';
import 'image_viewer.dart';

class PropertyCard extends ConsumerWidget {
  final Property property;

  const PropertyCard({super.key, required this.property});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    String monthly = property.propertyFor == "Rent" ? "/Month" : "";
    String image = property.imageUrl ??
            (property.images != null && property.images!.isNotEmpty
                ? property.images!.first
                : "https://via.placeholder.com/300");

    // 🔹 جلب بيانات المستخدم الحالي
    final authState = ref.watch(authNotifierProvider);
    final currentUser = authState.user;

    // 🔹 نأخذ اسم المالك مباشرة من بيانات العقار القادمة من السيرفر
    final ownerName = property.user?.name ?? "Unknown Owner";
    
    // 🔹 تحقق مما إذا كان العقار يخص المستخدم الحالي
    final isMyProperty = currentUser?.id == property.personId;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 3,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () {

              List<String> propertyImages =
              property.images?.isNotEmpty == true
                  ? property.images!
                  : [property.imageUrl ?? "https://via.placeholder.com/600"];

              showDialog(
                context: context,
                builder: (_) => ImageViewer(
                  images: propertyImages,
                ),
              );

            },
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
              child: SizedBox(
                height: 145,
                width: double.infinity,
                child: Image.network(
                  image,
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey[300],
                      child: const Icon(Icons.image, size: 40),
                    );
                  },
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      property.type ?? "",
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                      ),
                    ),
                    Consumer(
                      builder: (context, ref, child) {
                        // المفضلة
                        final savedProperties = ref.watch(savedPropertiesProvider);
                        final isSaved = savedProperties.contains(property.id);

                        // اللايكات
                        final liked = ref.watch(likesProvider)[property.id]?['liked'] ?? false;
                        final likesCount = ref.watch(likesProvider)[property.id]?['count'] ?? property.likesCount ?? 0;

                        return Row(
                          children: [
                            IconButton(
                              icon: Icon(
                                liked ? Icons.favorite : Icons.favorite_border,
                                color: liked ? Colors.red : Colors.grey,
                              ),
                              onPressed: () async {
                                if (property.id == null) return;

                                final result = await toggleLike(property.id!); // دالة ApiService

                                final newCount = liked ? likesCount - 1 : likesCount + 1;
                                ref.read(likesProvider.notifier).updateLike(property.id!, result['liked'], newCount);
                              },
                            ),
                            Text('$likesCount'),
                          ],
                        );
                      },
                    ),
                  ],
                ),
                Text(
                  '\$${property.price ?? 0} $monthly',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 7),
                Row(
                  children: [
                    Icon(Icons.location_on, size: 16, color: Colors.grey[600]),
                    const SizedBox(width: 5),
                    Expanded(
                      child: Text(
                        property.location ?? "No location",
                        style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.bed, size: 16, color: Colors.grey[600]),
                        const SizedBox(width: 5),
                        Text(
                          '${property.rooms ?? 0} Rooms',
                          style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                        ),
                        const SizedBox(width: 15),
                        Icon(Icons.aspect_ratio, size: 16, color: Colors.grey[600]),
                        const SizedBox(width: 5),
                        Text(
                          '${property.area ?? 0} Sqft',
                          style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                        ),
                      ],
                    ),
                    ElevatedButton.icon(
                      icon: Icon(isMyProperty ? Icons.delete : Icons.message, size: 16,color: Colors.black87,),
                      label: Text(
                        isMyProperty ? 'Delete' : ownerName,
                        style: TextStyle(fontSize: 11,color: Colors.black,),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isMyProperty ? Colors.red[600] : Colors.grey[200],
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
                      ),
                      onPressed: () async {
                        if (isMyProperty) {
                          // تأكيد الحذف
                          final confirmed = await showDialog<bool>(
                            context: context,
                            builder: (ctx) => AlertDialog(
                              title: const Text('Confirm Delete'),
                              content: const Text('Are you sure you want to delete this property?'),
                              actions: [
                                TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
                                TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Delete')),
                              ],
                            ),
                          );

                          if (confirmed == true) {
                            // 🔹 إرسال طلب الحذف للسيرفر
                            final authState = ref.read(authNotifierProvider);
                            final token = authState.token; 
                            if (property.id != null && token != null) {
                              final success = await ref.read(propertyProvider).deleteProperty(property.id!, token);

                              if (success) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Property deleted successfully')),
                                );

                                // 🔹 تحديث قائمة العقارات بعد الحذف
                                ref.invalidate(allProperty);
                                ref.invalidate(myPropertiesProvider);
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Failed to delete property')),
                                );
                              }
                            }
                          }
                        } else {
                          // زر الرسائل للمستخدم الآخر
                          final token = ref.read(authNotifierProvider).token;
                          if (token == null) return;

                          final conversationId = await ref.read(propertyProvider).getOrCreateConversation(property.id!, token);

                          if (context.mounted) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => MessageScreen(
                                  userId: property.personId.toString(),
                                  conversationId: conversationId,
                                  receiverName: ownerName,
                                ),
                              ),
                            );
                          }
                        }
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
