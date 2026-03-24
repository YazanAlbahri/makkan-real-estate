import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Category extends StatelessWidget {
  const Category({super.key,required this.catName});
  final String catName;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(10),
      padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
      decoration: const BoxDecoration(
          color: Color(0xffefeded),
      borderRadius: BorderRadius.all(Radius.circular(3))),
      child:  Text(catName,style: const TextStyle(fontWeight: FontWeight.bold,fontSize: 15),),
    );
  }
}
