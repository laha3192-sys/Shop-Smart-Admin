import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';

class SigInWithGoogleBottom extends StatelessWidget {
  const SigInWithGoogleBottom({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.all(12),
        foregroundColor: Colors.black,
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(12),
        ),
      ),

      onPressed: () async {},
      icon: Icon(Ionicons.logo_google, color: Colors.red),
      label: Text(
        'Sign in with google',
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
    );
  }
}
