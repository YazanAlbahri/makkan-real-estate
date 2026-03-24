import 'package:flutter/material.dart';

class SearchBarWithFilter extends StatelessWidget {
  final VoidCallback onSearchTap;

  const SearchBarWithFilter({
    super.key,
    required this.onSearchTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap:  onSearchTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            // ✅ مربع البحث
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.only(topLeft: Radius.circular(30),bottomLeft: Radius.circular(30)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      blurRadius: 10,
                      spreadRadius: 2,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: const Row(
                  children: [
                    Icon(Icons.search, color: Colors.grey, size: 24),
                    SizedBox(width: 10),
                    Text(
                      "Search ",
                      style: TextStyle(color: Colors.grey, fontSize: 16),
                    ),
                  ],
                ),
              ),
            ),
        // تباعد بين البحث والفلتر

            // ✅ زر الفلتر
            Container(
              padding: const EdgeInsets.all(15),
              decoration:  BoxDecoration(
                color: const Color(0xff1b7b94),
                borderRadius: const BorderRadius.only(topRight: Radius.circular(15),bottomRight: Radius.circular(15)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    blurRadius: 10,
                    spreadRadius: 2,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: const Icon(Icons.tune, color: Colors.white, size: 24),
            ),
          ],
        ),
      ),
    );
  }
}
