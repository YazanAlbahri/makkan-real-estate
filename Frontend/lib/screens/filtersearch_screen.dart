import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/property_filter.dart';
import '../providers/property_provider.dart';
import '../widgets/selectors.dart/bedroom_selector.dart';
import '../widgets/selectors.dart/location_selector.dart';
import '../widgets/selectors.dart/lookingfor_selector.dart';
import '../widgets/selectors.dart/propertytype_selector.dart';
import 'filtered_property.dart'; // Ensure this import is correct

class FilterScreen extends ConsumerStatefulWidget {
  const FilterScreen({super.key});

  @override
  ConsumerState<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends ConsumerState<FilterScreen> {
  String selectedOption = "Sale";
  Set<String> selectedPropertyTypes = {"House"};
  RangeValues priceRange = const RangeValues(0, 200000);
  String selectedBedrooms = "Any";
  String selectedLocation = "location 1" ;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfffdfdfe),
      appBar: AppBar(
        title: const Text('Filters'),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                selectedOption = "Sale";
                selectedPropertyTypes = {"House"};
                priceRange = const RangeValues(0, 200000);
                selectedBedrooms = "Any";
                selectedLocation = 'location 1';
              });
            },
            child: const Text('Reset'),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  LookingForSelector(
                    selectedOption: selectedOption,  // يتم تمرير القيمة المخزنة في FilterScreen
                    onOptionSelected: (newOption) {
                      setState(() {
                        selectedOption = newOption;
                      });
                    },
                  ),

                  const SizedBox(height: 30,),
                  LocationSelector(
                    selectedLocation: selectedLocation, // القيمة الحالية من FilterScreen
                    onLocationSelected: (newLocation) {
                      setState(() {
                        selectedLocation = newLocation;
                      });
                    },
                  ),
                  const SizedBox(height: 30),
                  PropertyTypeSelector(
                    selectedPropertyTypes: selectedPropertyTypes, // القيم الحالية
                    onPropertyTypesSelected: (newSelection) {
                      setState(() {
                        selectedPropertyTypes = newSelection;
                      });
                    },
                  ),

                  const SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Price Range', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      Text('\$${priceRange.start.toInt()} - \$${priceRange.end.toInt()}',
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Color(0xff12596b))),
                    ],
                  ),
                  const SizedBox(height: 20),
                  // Position the RangeSlider below the PriceChart
                  RangeSlider(
                    values: priceRange,
                    min: 0,
                    max: 200000,
                    divisions: 20,
                    activeColor: const Color(0xff41c9c5),
                    inactiveColor: Colors.grey[300],
                    onChanged: (values) {
                      setState(() {
                        priceRange = values;
                      });
                    },
                  ),
                  const SizedBox(height: 30),
                  BedroomSelector(
                    selectedBedrooms: selectedBedrooms, // القيمة الحالية من FilterScreen
                    onBedroomSelected: (newBedroom) {
                      setState(() {
                        selectedBedrooms = newBedroom;
                      });
                    },
                  ),

                ],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(20),
            width: double.infinity,
            color: Colors.white,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff12596b),
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () async {
                final filter = PropertyFilter(
                  location: selectedLocation,
                  propertyFor: selectedOption,
                  propertyTypes: selectedPropertyTypes.isEmpty ? null : selectedPropertyTypes,
                  minPrice: priceRange.start,
                  maxPrice: priceRange.end,
                  rooms: selectedBedrooms,
                );

                // 1. تحديث بيانات الفلتر
                ref.read(propertyFilterProvider.notifier).state = filter;

                if (context.mounted) {
                  // 3. الانتقال إلى شاشة النتائج
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SearchResultScreen()),
                  );
                }
              },
              child: const Text('Show Properties', style: TextStyle(fontSize: 16, color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }

}