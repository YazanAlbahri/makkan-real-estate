import 'package:flutter/material.dart';

class BedroomSelector extends StatelessWidget {
  final String selectedBedrooms;
  final Function(String) onBedroomSelected;

  const BedroomSelector({
    super.key,
    required this.selectedBedrooms,
    required this.onBedroomSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Rooms', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: ["Any", "1", "2", "3", "4"].map((bedroom) {
            return Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1), // ظل خفيف
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
                borderRadius: BorderRadius.circular(20),
              ),
              child: ChoiceChip(
                label: Text(bedroom),
                selected: selectedBedrooms == bedroom,
                selectedColor: const Color(0xff4d9acf),
                labelStyle: TextStyle(
                  color: selectedBedrooms == bedroom ? Colors.white : Colors.black,
                ),
                onSelected: (selected) {
                  onBedroomSelected(bedroom);
                },
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
