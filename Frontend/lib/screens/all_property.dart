import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/property_provider.dart';
import '../widgets/all_prperty_card.dart';
import '../widgets/home_screen_widgets/search.dart';
import 'filtersearch_screen.dart';


// from dummy
class AllProperty extends ConsumerWidget {
  const AllProperty({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final properties = ref.watch(allProperty);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Properties'),
      ),
      body: properties.when(
        data: (properties) => ListView.builder(
          padding: const EdgeInsets.all(10),
          itemCount: properties.length + 1, // زيادة العدد لاستيعاب شريط البحث
          itemBuilder: (context, index) {
            if (index == 0) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  SearchBarWithFilter(onSearchTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const FilterScreen()));
                  },),
                  const SizedBox(height: 15),
                ],
              );
            }
            final property = properties[index - 1]; // تعويض الفهرس بسبب إضافة شريط البحث
            return PropertyCard(property: property);
          },
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
    );
  }
}
