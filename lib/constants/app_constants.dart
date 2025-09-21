import 'package:flutter/material.dart';

class AppConstants {
  static const String productImageUrl =
      'https://png.pngitem.com/pimgs/s/165-1651935_nike-air-max-sneakers-nike-air-force-1.png';

  static List<String> categoriesList = [
    'Phones',
    'Laptops',
    'Electronics',
    'Watches',
    'Clothes',
    'Shoes',
    'Books',
    'Cosmetics',
    'Accessories',
  ];
  static List<DropdownMenuItem<String>>? get categoriesDropDownList {
    List<DropdownMenuItem<String>>? menuItems =
        List<DropdownMenuItem<String>>.generate(
          categoriesList.length,
          (index) => DropdownMenuItem(
            value: categoriesList[index],
            child: Text(categoriesList[index]),
          ),
        );
    return menuItems;
  }
}
