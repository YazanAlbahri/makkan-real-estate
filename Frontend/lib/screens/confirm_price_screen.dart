import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../models/property.dart';
import '../notifier/auth_notifier.dart';
import '../providers/property_provider.dart';
import 'my_properties_screen.dart';

class ConfirmScreen extends ConsumerStatefulWidget  {
  final Property property;
  const ConfirmScreen({
    super.key,
    required this.property,
  });
  @override
  ConsumerState<ConfirmScreen> createState() => _ConfirmScreenState();
}

class _ConfirmScreenState extends ConsumerState<ConfirmScreen> {

  final double estimatedPrice = 75000; // سعر وهمي
  List<XFile> mainImage = [];
  List<XFile> galleryImages = [];
  final ImagePicker _picker = ImagePicker();

  @override
  Widget build(BuildContext context) {
    final publishState = ref.watch(publishPropertyProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Confirm Property'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //  السعر
            const Text(
              'Estimated Price',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '\$ $estimatedPrice',
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
            ),

            const SizedBox(height: 30),

            //  صورة الاساسية
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Property Main Image',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                if (mainImage.isEmpty)
                  const Padding(
                    padding: EdgeInsets.only(top: 4),
                    child: Text(
                      'Required',
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 13,
                      ),
                    ),
                  ),
              ],
            ),

            const SizedBox(height: 10),

          GestureDetector(
            onTap: pickMainImage,
            child: Container(
              height: 180,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey),
                color: Colors.grey.shade200,
              ),
              child: mainImage.isEmpty
                  ? _emptyPlaceholder('Upload Main Image')
                  : ClipRRect(
                borderRadius: BorderRadius.circular(12),
                      child: Image.file(
                       File(mainImage[0].path),
                       fit: BoxFit.cover,
                       width: double.infinity,
                ),
              ),
            ),
          ),

            const SizedBox(height: 30),

            // صور داخلية
            const Text(
              'Property Gallery',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: List.generate(
                4,
                    (index) { // <-- هنا تعرف index
                  return GestureDetector(
                    onTap: () async {
                      final XFile? picked =
                      await _picker.pickImage(source: ImageSource.gallery);
                      if (picked != null) {
                        setState(() {
                          if (index < galleryImages.length) {
                            galleryImages[index] = picked;
                          } else {
                            galleryImages.add(picked);
                          }
                        });
                      }
                    },
                    child: Container(
                      height: 100,
                      width: 100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey),
                        color: Colors.grey.shade200,
                      ),
                      child: index < galleryImages.length
                          ? ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.file(
                          File(galleryImages[index].path),
                          fit: BoxFit.cover,
                        ),
                      )
                          : _emptyPlaceholder('Add'),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 40),

            // 🔹 زر التأكيد
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: mainImage.isEmpty
                      ? Colors.grey
                      : const Color(0xff14596b),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                onPressed: publishState.isLoading ||  mainImage.isEmpty
                    ? null
                    : () async{
                  final allImages = [mainImage.first, ...galleryImages];

                  await ref.read(publishPropertyProvider.notifier)
                      .publish(widget.property, allImages);

                  final state = ref.read(publishPropertyProvider);

                  if (state.hasError) {
                    if (!context.mounted) return;

                    print(state.error); // 👈 مهم جداً

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(state.error.toString())),
                    );
                    return;
                  }
                  if (!context.mounted) return;

                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const MyPropertiesScreen(),
                    ),
                  );
                },
                child: publishState.isLoading
                    ? const SizedBox(
                  height: 20,
                  width: 20,
                        child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
                    : const Text(
                  'Confirm & Publish',
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              )
            ),
          ],
        ),
      ),
    );
  }

  // اختيار الصورة الرئيسية
  Future<void> pickMainImage() async {
    final XFile? picked = await _picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        mainImage = [picked];
      });
    }
  }

// اختيار الصور للـ gallery
  Future<void> pickGalleryImages() async {
    final List<XFile> picked = await _picker.pickMultiImage();
    if (picked.isNotEmpty) {
      setState(() {
        galleryImages = picked;
      });
    }
  }


  Widget _emptyPlaceholder(String text) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.add_a_photo, size: 30, color: Colors.grey),
          const SizedBox(height: 5),
          Text(text, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

}
