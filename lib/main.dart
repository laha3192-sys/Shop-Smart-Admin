import 'package:e_commerce_and_admin_app/constants/theme_data.dart';
import 'package:e_commerce_and_admin_app/firebase_options.dart';
import 'package:e_commerce_and_admin_app/providers/orders_provider.dart';
import 'package:e_commerce_and_admin_app/providers/product_provider.dart';
import 'package:e_commerce_and_admin_app/providers/theme_provider.dart';
import 'package:e_commerce_and_admin_app/screens/dashboard_screen.dart';
import 'package:e_commerce_and_admin_app/screens/edit_or_upload_product_screen.dart';
import 'package:e_commerce_and_admin_app/screens/inner_screens/orders/orders_screen.dart';
import 'package:e_commerce_and_admin_app/screens/search_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const EcommerceAndAdminApp());
}

class EcommerceAndAdminApp extends StatelessWidget {
  const EcommerceAndAdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => ThemeProvider()),
        ChangeNotifierProvider(create: (context) => ProductProvider()),
        ChangeNotifierProvider(create: (context) => OrdersProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Shop Smart Admin',
            theme: Styles.themeData(
              isDarkTheme: themeProvider.getIsDarkTheme,
              context: context,
            ),
            // home: LoginScreen(),
            home: DashboardScreen(),
            routes: {
              OrdersScreen.routName: (context) => const OrdersScreen(),
              SearchScreen.routName: (context) => const SearchScreen(),
              EditOrUploadProductScreen.routName: (context) =>
                  const EditOrUploadProductScreen(),
            },
          );
        },
      ),
    );
  }
}
