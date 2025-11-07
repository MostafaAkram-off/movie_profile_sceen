import 'package:flutter/material.dart';
import 'package:movie_profile_sceen/profile_screen.dart';

import 'edit_profile.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        ProfileScreen.routeName: (_) => const ProfileScreen(),
        EditProfile.routeName: (_) => const EditProfile(),
      },
      initialRoute: ProfileScreen.routeName,
      debugShowCheckedModeBanner: false,
    );
  }
}
