import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:my_profile_app/models/user_profile.dart';
// Import custom widget for reusability
import 'package:my_profile_app/widgets/contact_card.dart';

class ProfileScreen extends StatelessWidget {
  final UserProfile profile;
  const ProfileScreen({super.key, required this.profile});

  // Function to launch a URL or app (e.g., for social media)
  void _launchUrl(String url) {
    // In a real app, you would use a package like 'url_launcher' here.
    print("Launching URL: $url");
    // Example: launchUrl(Uri.parse(url));
  }

  @override
  Widget build(BuildContext context) {
    // LayoutBuilder provides constraints for flexible UI across different devices
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Profile"),
        backgroundColor: Colors.deepPurple,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          // Determine if we are in a wide layout (e.g., tablet/desktop)
          bool isWide = constraints.maxWidth > 600;

          return Center(
            child: SingleChildScrollView(
              // Max width for content on wide screens for better readability
              child: Container(
                constraints: BoxConstraints(maxWidth: isWide ? 800 : double.infinity),
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: <Widget>[
                    // 1. Profile Picture
                    CircleAvatar(
                      radius: 60,
                      // 🔑 Correctly using the registered asset path for the profile picture
                      backgroundImage: const AssetImage('assets/images/jpeg.jpg'),
                      child: Container(
                        // Optional: Placeholder icon is kept, but will be covered by the image if it loads.
                        alignment: Alignment.center,
                      ),
                    ),
                    const SizedBox(height: 10),

                    // 2. Name, Profession, Bio
                    Text(
                      profile.name,
                      style: TextStyle(
                        fontSize: isWide ? 32 : 28, // Responsive text size
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      profile.profession,
                      style: TextStyle(
                        fontSize: isWide ? 20 : 18,
                        color: Colors.deepPurple,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    ),
                    const Divider(height: 30),

                    // 3. Contact Details in Card Layout
                    _buildContactSection(context),
                    const SizedBox(height: 20),

                    // 4. Social Media Icons
                    _buildSocialMediaRow(),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      // Floating Action Button for navigation
      // ... inside the Scaffold widget

// Floating Action Button (Extended) for navigation
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // Navigate to the About Me page
          Navigator.pushNamed(context, '/about');
        },
        backgroundColor: Colors.deepPurple,
        // 🔑 Use the 'label' property for the text
        label: const Text(
          "NEXT", // Or simply "NEXT"
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        // 🔑 Use the 'icon' property for a small icon next to the text (optional)
        icon: const Icon(
          Icons.arrow_forward_ios,
          color: Colors.white,
          size: 16,
        ),
      ),
    );
  }

  // --- Helper Methods for Clarity and Structure ---

  Widget _buildContactSection(BuildContext context) {
    // Custom ContactCard widget for reusability and clean layout
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(horizontal: 10),
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            ContactCard(
              icon: Icons.email,
              label: "Email",
              value: profile.email,
              onTap: () => _launchUrl("mailto:${profile.email}"),
            ),
            const Divider(),
            ContactCard(
              icon: Icons.phone,
              label: "Phone",
              value: profile.phone,
              onTap: () => _launchUrl("tel:${profile.phone}"),
            ),
            const Divider(),
            ContactCard(
              icon: Icons.location_on,
              label: "Location",
              value: profile.location,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSocialMediaRow() {
    // Row widget for horizontal arrangement of icons
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        IconButton(
          icon: const FaIcon(FontAwesomeIcons.linkedin, color: Color(0xFF0A66C2), size: 30),
          onPressed: () => _launchUrl(profile.linkedinUrl),
        ),
        const SizedBox(width: 20),
        IconButton(
          icon: const FaIcon(FontAwesomeIcons.github, color: Colors.black, size: 30),
          onPressed: () => _launchUrl(profile.githubUrl),
        ),
        const SizedBox(width: 20),
      ],
    );
  }
}

