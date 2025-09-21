import 'package:e_commerce_and_admin_app/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class DashboardBottom extends StatelessWidget {
  const DashboardBottom({
    super.key,
    required this.title,
    required this.imagePath,
    required this.onTap,
  });
  final String title, imagePath;
  final Function() onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(imagePath, height: 65, width: 65),
            SizedBox(height: 20),
            CustomText(text: title),
          ],
        ),
      ),
    );
  }
}
