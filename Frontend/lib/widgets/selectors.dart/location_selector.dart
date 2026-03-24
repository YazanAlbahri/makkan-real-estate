import 'package:flutter/material.dart';

class LocationSelector extends StatelessWidget {
  final String selectedLocation;
  final Function(String) onLocationSelected;

  const LocationSelector({
    super.key,
    required this.selectedLocation,
    required this.onLocationSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Select Location', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2), // ظل خفيف
                blurRadius: 8,
                offset: const Offset(0, 1), // اتجاه الظل للأسفل
              ),
            ],
          ),
          child: DropdownButtonFormField<String>(
            value: selectedLocation,
            decoration: const InputDecoration(
              contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 12),
              border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10)), borderSide: BorderSide.none),
            ),
            items: ["location 1", "location 2", "location 3", "location 4", "location 5"].map((String location) {
              return DropdownMenuItem<String>(
                value: location,
                child: Text(location),
              );
            }).toList(),
            onChanged: (String? newValue) {
              if (newValue != null) {
                onLocationSelected(newValue);
              }
            },
          ),
        ),
      ],
    );
  }
}
