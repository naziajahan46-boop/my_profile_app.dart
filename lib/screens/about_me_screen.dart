import 'package:flutter/material.dart';
import 'package:my_profile_app/models/user_profile.dart';

class AboutMeScreen extends StatelessWidget {
  final UserProfile profile;
  const AboutMeScreen({super.key, required this.profile});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("About Me"),
        backgroundColor: Colors.deepPurple,
        // The back button is automatically added by Scaffold when navigating
        // from a screen using Navigator.push
      ),
      // Use LayoutBuilder for responsiveness on the About Me content as well
      body: LayoutBuilder(
        builder: (context, constraints) {
          // Max width for content on wide screens
          final double maxWidth = constraints.maxWidth > 800 ? 800 : constraints.maxWidth;

          return Center(
            child: SizedBox(
              width: maxWidth,
              child: ListView(
                padding: const EdgeInsets.all(16.0),
                children: <Widget>[
                  // 1. Education Section
                  _buildSectionHeader("Education 🎓"),
                  ...profile.education.map((item) => Padding(
                    padding: const EdgeInsets.only(left: 8.0, bottom: 8.0),
                    child: Text(item, style: const TextStyle(fontSize: 16)),
                  )),
                  const Divider(height: 30),

                  // 2. Skills Section
                  _buildSectionHeader("Skills 💻"),
                  _buildSkillsSection(profile.skills),
                  const Divider(height: 30),

                  // 3. Hobbies Section
                  _buildSectionHeader("Hobbies 🏞️"),
                  ...profile.hobbies.map((item) => ListTile(
                    leading: const Icon(Icons.check_circle_outline, color: Colors.deepPurple),
                    title: Text(item),
                  )),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // --- Helper Methods for Clarity and Structure ---

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 10.0, bottom: 10.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _buildSkillsSection(List<String> skills) {
    // Use the Wrap widget for an adaptive, flowing list of Chips
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Wrap(
        spacing: 8.0, // horizontal spacing
        runSpacing: 4.0, // vertical spacing
        children: skills
            .map((skill) => Chip(
          label: Text(skill),
          backgroundColor: Colors.deepPurple.shade100,
          labelStyle: const TextStyle(color: Colors.deepPurple, fontWeight: FontWeight.w500),
          padding: const EdgeInsets.all(8),
        ))
            .toList(),
      ),
    );
  }
}