import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  late Animation<double> fadeAnimation;

  late Animation<Offset> slideAnimation;

  int hoverSocial = -1;

  Future<void> openUrl(String url) async {
    final Uri uri = Uri.parse(url);

    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  // Send Message Email Function
  Future<void> sendEmail() async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: 'your-email@gmail.com',
      query:
          'subject=Portfolio Contact&body=Hello Faraz, I want to discuss a project.',
    );

    await launchUrl(emailUri);
  }

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    fadeAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: controller, curve: Curves.easeIn));

    slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: controller, curve: Curves.easeOut));

    controller.forward();
  }

  @override
  void dispose() {
    controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: fadeAnimation,

      child: SlideTransition(
        position: slideAnimation,

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Center(
              child: const Text(
                "Contact Me",

                style: TextStyle(
                  color: Colors.white,

                  fontSize: 32,

                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 15),

            Center(
              child: const Text(
                "Have a project in mind? Let's work together and create something amazing.",

                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),
            ),

            const SizedBox(height: 40),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      contactItem(Icons.email, "Email", "cfaraz407@gmail.com"),

                      const SizedBox(height: 25),

                      contactItem(Icons.location_on, "Location", "Pakistan"),

                      const SizedBox(height: 25),

                      contactItem(
                        Icons.work,
                        "Available For",
                        "Freelance Projects",
                      ),

                      const SizedBox(height: 35),

                      Row(
                        children: [
                          socialButton(
                            FontAwesomeIcons.github,
                            "GitHub",
                            "https://github.com/Faraz-hussain103",
                            0,
                          ),

                          const SizedBox(width: 15),

                          socialButton(
                            FontAwesomeIcons.linkedin,
                            "LinkedIn",
                            "https://www.linkedin.com/in/faraz-chandio/",
                            1,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 40),

                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(25),

                    decoration: BoxDecoration(
                      color: const Color(0xff161B22),

                      borderRadius: BorderRadius.circular(25),
                    ),

                    child: Column(
                      children: [
                        inputField("Your Name", Icons.person),

                        const SizedBox(height: 20),

                        inputField("Your Email", Icons.email),

                        const SizedBox(height: 20),

                        inputField("Your Message", Icons.message, maxLines: 5),

                        const SizedBox(height: 25),

                        SizedBox(
                          width: double.infinity,

                          height: 50,

                          child: ElevatedButton(
                            onPressed: () {
                              sendEmail();
                            },

                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blueAccent,

                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),

                            child: const Text(
                              "Send Message",

                              style: TextStyle(
                                color: Colors.white,

                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget socialButton(IconData icon, String name, String url, int index) {
    return MouseRegion(
      onEnter: (_) {
        setState(() {
          hoverSocial = index;
        });
      },

      onExit: (_) {
        setState(() {
          hoverSocial = -1;
        });
      },

      child: GestureDetector(
        onTap: () {
          openUrl(url);
        },

        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),

          transform: Matrix4.translationValues(
            0,

            hoverSocial == index ? -8 : 0,

            0,
          ),

          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),

          decoration: BoxDecoration(
            color: Colors.blueAccent.withOpacity(.15),

            borderRadius: BorderRadius.circular(12),
          ),

          child: Row(
            children: [
              FaIcon(icon, color: Colors.blueAccent),

              const SizedBox(width: 8),

              Text(
                name,

                style: const TextStyle(color: Colors.white, fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget contactItem(IconData icon, String title, String value) {
    return Row(
      children: [
        Icon(icon, color: Colors.blueAccent),

        const SizedBox(width: 15),

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Text(title, style: const TextStyle(color: Colors.white70)),

            Text(value, style: const TextStyle(color: Colors.white)),
          ],
        ),
      ],
    );
  }

  Widget inputField(String hint, IconData icon, {int maxLines = 1}) {
    return TextField(
      maxLines: maxLines,

      style: const TextStyle(color: Colors.white),

      decoration: InputDecoration(
        hintText: hint,

        hintStyle: const TextStyle(color: Colors.white54),

        prefixIcon: Icon(icon, color: Colors.blueAccent),

        filled: true,

        fillColor: const Color(0xff0D1117),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),

          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
