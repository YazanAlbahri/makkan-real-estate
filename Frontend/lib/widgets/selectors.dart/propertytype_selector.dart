import 'package:flutter/material.dart';

class PropertyTypeSelector extends StatelessWidget {
  final Set<String> selectedPropertyTypes;
  final Function(Set<String>) onPropertyTypesSelected;

  const PropertyTypeSelector({
    super.key,
    required this.selectedPropertyTypes,
    required this.onPropertyTypesSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Property Type', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 20),
        Wrap(
          spacing: 15,
          runSpacing: 15,
          children: ["House", "Apartment", "Office", "Penthouse", "Villa"].map((type) {
            bool isSelected = selectedPropertyTypes.contains(type);
            return Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1), // ظل خفيف
                    blurRadius: 8,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: FilterChip(
                label: Text(type),
                selected: isSelected,
                backgroundColor: const Color(0xfff3f7f8),
                selectedColor: const Color(0xff4c98ce),
                labelStyle: TextStyle(color: isSelected ? Colors.white : Colors.black),
                onSelected: (selected) {
                  Set<String> updatedSelection = Set.from(selectedPropertyTypes);
                  if (selected) {
                    updatedSelection.add(type);
                  } else {
                    updatedSelection.remove(type);
                  }
                  onPropertyTypesSelected(updatedSelection);
                },
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
