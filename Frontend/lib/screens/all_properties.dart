import 'package:flutter/material.dart';
import 'package:your_property/providers/api_provider.dart';

import '../models/property.dart';
import '../widgets/all_prperty_card.dart';
import '../widgets/home_screen_widgets/search.dart';
import 'filtersearch_screen.dart';

class PropertiesPage extends StatefulWidget {
  const PropertiesPage({super.key});

  @override
  State<PropertiesPage> createState() => _PropertiesPageState();
}

class _PropertiesPageState extends State<PropertiesPage> {
  final ApiServices api = ApiServices();
  final ScrollController _scrollController = ScrollController();

  List<Property> properties = [];
  int currentPage = 1;
  bool isLoading = false;
  bool hasMore = true;

  late ScrollController controller;

  @override
  void initState() {
    super.initState();
    controller = ScrollController()
      ..addListener(() {
        if (controller.position.pixels >=
            controller.position.maxScrollExtent - 200) {
          fetchProperties();
        }
      });

    fetchProperties(); // أول مرة فقط
  }

  Future<void> fetchProperties() async {
    if (isLoading || !hasMore) return;

    isLoading = true;

    final response = await api.getProperties(page: currentPage);

    final List data = response['data'];

    properties.addAll(
      data.map((e) => Property.fromJson(e)).toList(),
    );

    // 🔥 الأهم
    hasMore = response['next_page_url'] != null;
    currentPage++;

    isLoading = false;
    setState(() {});
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Properties')),
      body:
      Column(
        children: [
          const SizedBox(height: 10),
          SearchBarWithFilter(onSearchTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => const FilterScreen()));
          },),
          ListView.builder(
            controller: _scrollController,
            itemCount: properties.length + (hasMore ? 1 : 0),
            itemBuilder: (context, index) {
              if (index < properties.length) {
                final property = properties[index];
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 15),
                    PropertyCard(property: property)
                  ],
                );
              }else {
                return const Padding(
                  padding: EdgeInsets.all(16),
                  child: Center(child: CircularProgressIndicator()),
                );
              }
            },
          ),
        ],
      ),
    );
  }
}
