import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/property.dart';
import '../notifier/saved_properties_notifier.dart';
import '../widgets/all_prperty_card.dart'; // استبدل بمسار ملف الموديل الفعلي

class SavedPropertiesScreen extends ConsumerWidget {
  final List<Property> allProperties; // جميع العقارات القادمة من API

  const SavedPropertiesScreen({super.key, required this.allProperties});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final savedPropertyIds = ref.watch(savedPropertiesProvider);
    final savedProperties = allProperties.where((p) => savedPropertyIds.contains(p.id)).toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Saved Properties")),
      body: savedProperties.isEmpty
          ? const Center(child: Text("No saved properties yet"))
          : ListView.builder(
        itemCount: savedProperties.length,
        itemBuilder: (context, index) {
          final property = savedProperties[index];
          return PropertyCard(property: property,);
        },
      ),
    );
  }
}
