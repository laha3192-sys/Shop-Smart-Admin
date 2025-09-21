import 'package:e_commerce_and_admin_app/screens/edit_or_upload_product_screen.dart';
import 'package:e_commerce_and_admin_app/screens/inner_screens/orders/orders_screen.dart';
import 'package:e_commerce_and_admin_app/screens/search_screen.dart';
import 'package:e_commerce_and_admin_app/services/assets_manager.dart';
import 'package:flutter/widgets.dart';

class DashboardBottomModel {
  final String text, imagePath;
  final Function onPressed;

  DashboardBottomModel({
    required this.text,
    required this.imagePath,
    required this.onPressed,
  });
  static List<DashboardBottomModel> dashboardBtnList(BuildContext context) => [
    DashboardBottomModel(
      text: "Add a new Product",
      imagePath: AssetsManager.cloud,
      onPressed: () {
        Navigator.pushNamed(context, EditOrUploadProductScreen.routName);
      },
    ),
    DashboardBottomModel(
      text: "Inspect all Products",
      imagePath: AssetsManager.shoppingCart,
      onPressed: () {
        Navigator.pushNamed(context, SearchScreen.routName);
      },
    ),
    DashboardBottomModel(
      text: "View Orders",
      imagePath: AssetsManager.orderDasboard,
      onPressed: () {
        Navigator.pushNamed(context, OrdersScreen.routName);
      },
    ),
  ];
}
