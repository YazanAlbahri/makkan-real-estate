import 'package:flutter/material.dart';

class LookingForSelector extends StatelessWidget {
  final String selectedOption;
  final Function(String) onOptionSelected;

  const LookingForSelector({
    super.key,
    required this.selectedOption,
    required this.onOptionSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Looking For', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(child: _buildSelectableContainer("Sale", Icons.house_outlined)),
            const SizedBox(width: 20),
            Expanded(child: _buildSelectableContainer("Rent", Icons.vpn_key)),
          ],
        ),
      ],
    );
  }

  Widget _buildSelectableContainer(String text, IconData icon) {
    bool isSelected = selectedOption == text;
    return GestureDetector(
      onTap: () {
        onOptionSelected(text);
      },
      child: Container(
        height: 190,
        padding: const EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xff12596b) : const Color(0xfff3f7f8),
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2), // ظل خفيف
              blurRadius: 8,
              offset: const Offset(0, 1), // اتجاه الظل للأسفل
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: isSelected ? Colors.white : Colors.black54),
            const SizedBox(height: 5),
            Text(text,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: isSelected ? Colors.white : Colors.black)),
          ],
        ),
      ),
    );
  }
}
