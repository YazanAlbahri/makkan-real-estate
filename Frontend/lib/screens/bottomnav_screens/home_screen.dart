import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:your_property/widgets/categorie.dart';

import '../../providers/property_provider.dart';
import '../../widgets/all_prperty_card.dart';
import '../../widgets/home_screen_widgets/arrow_button.dart';
import '../../widgets/home_screen_widgets/search.dart';
import '../../widgets/home_screen_widgets/side_menu.dart';
import '../all_property.dart';
import '../filtersearch_screen.dart';
import '../profile_page_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categoriesAsync = ['Houses','Apartments','Offices','Villas','Penthouses'];
    final recommendedAsync = ref.watch(recommendedPropertiesProvider);

    return Scaffold(
      backgroundColor: const Color(0xfffdfdfe),
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // IconButton(onPressed: (){
            //
            // }, icon: const Icon(Icons.menu)),
            const Text('Makkan', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 20)),
            IconButton(
              icon: Icon(CupertinoIcons.profile_circled),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => ProfilePage()),
                );
              },
            )
          ],
        ),
        leading: Builder(
          builder: (BuildContext context) {
            return IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () {
                Scaffold.of(context).openDrawer(); // فتح القائمة الجانبية
              },
            );
          },
        ),
      ),
      drawer: const SideMenu(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Finde your best \nproperty',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                        SearchBarWithFilter(onSearchTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const FilterScreen()));
                        },)
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                          margin: const EdgeInsets.symmetric(vertical:  10),
                          child: const Text('Categories', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
                      SizedBox(
                        height: 60,
                        child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: categoriesAsync.length,
                            itemBuilder: (context, index) {
                              return Category(catName: categoriesAsync[index]);
                            },
                          ),

                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                          margin: const EdgeInsets.only(top: 10),
                          child: const Text("Recommended for you",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),)),
                      SizedBox(
                        height: 360,
                        child: recommendedAsync.when(
                          loading: () => const Center(child: CircularProgressIndicator()),
                          error: (e, _) => Center(child: Text("Error $e")),
                          data: (properties) {
                            return ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: properties.length,
                              itemBuilder: (context, index) {
                                final property = properties[index];
                                return Container(
                                  width: 350,
                                  margin: const EdgeInsets.only(top: 20, left: 20, bottom: 20),
                                  child: PropertyCard(property: property),
                                );
                              },
                            );
                          },
                        ),
                      )
                    ],
                  ),
                  ArrowButton( onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const AllProperty(),));
                  },
                    text: 'explore more',)
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
