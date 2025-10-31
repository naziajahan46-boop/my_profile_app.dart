import 'package:flutter/material.dart';
import 'package:my_profile_app/models/user_profile.dart';
import 'package:my_profile_app/screens/about_me_screen.dart';
import 'package:my_profile_app/screens/profile_screen.dart';
import 'package:my_profile_app/screens/welcome_screen.dart';

void main() {
  runApp(MyProfileApp());
}

class MyProfileApp extends StatelessWidget {
  MyProfileApp({super.key});

  // The UserProfile data is passed down through the widget tree
  final UserProfile profileData = UserProfile.dummyProfile;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Profile App',
      // Define a custom theme using Material Design principles
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        // Adaptive UI: Use the platform-specific visual density
        visualDensity: VisualDensity.adaptivePlatformDensity,
        // Custom font example
        fontFamily: 'Roboto',
      ),
      // Define named routes for easier navigation
      initialRoute: '/',
      routes: {
        '/': (context) => const WelcomeScreen(),
        '/profile': (context) => ProfileScreen(profile: profileData),
        '/about': (context) => AboutMeScreen(profile: profileData),
      },
    );
  }
}