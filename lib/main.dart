import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:portfilo/contact_section.dart';
import 'package:portfilo/service_section.dart';

import 'sections/about_section.dart';
import 'projects/projects_section.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Faraz Portfolio',

      theme: ThemeData(scaffoldBackgroundColor: Colors.black),

      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {


late AnimationController _controller;

late Animation<double> _fade;

late Animation<Offset> _slide;



  final GlobalKey homeKey = GlobalKey();

  final GlobalKey aboutKey = GlobalKey();

  final GlobalKey projectsKey = GlobalKey();

  final GlobalKey servicesKey = GlobalKey();

  final GlobalKey contactKey = GlobalKey();

  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,

      duration: const Duration(seconds: 1),
    );

    _fade = Tween<double>(begin: 0, end: 1).animate(_controller);

    _slide = Tween<Offset>(
      begin: const Offset(-0.4, 0),

      end: Offset.zero,
    ).animate(_controller);

    _controller.forward();


    
  }

  @override
  void dispose() {
    _controller.dispose();

    _scrollController.dispose();

    super.dispose();
  }

  // ================= NAV ITEM =================

  Widget navItem(String title, GlobalKey key) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),

      child: TextButton(
        onPressed: () {
          Scrollable.ensureVisible(
            key.currentContext!,

            duration: const Duration(milliseconds: 700),

            curve: Curves.easeInOut,
          );
        },

        child: Text(
          title,

          style: const TextStyle(color: Colors.white, fontSize: 16),
        ),
      ),
    );
  }
  // ================= BUILD =================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        controller: _scrollController,

        child: Column(
          children: [
            // ================= NAVBAR =================
            // Padding(
            //   padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 25),

            //   child: Row(
            //     mainAxisAlignment: MainAxisAlignment.spaceBetween,

            //     children: [
                  

            //       Row(
            //         children: [
            //           navItem("Home", homeKey),

            //           navItem("About", aboutKey),

            //           navItem("Projects", projectsKey),

            //           navItem("Services", servicesKey),

            //           navItem("Contact", contactKey),
            //         ],
            //       ),
            //     ],
            //   ),
            // ),
  Padding(
  padding: const EdgeInsets.symmetric(
    horizontal: 40,
    vertical: 25,
  ),

  child: Row(
    mainAxisAlignment: MainAxisAlignment.end,

    children: [
      navItem("Home", homeKey),

      navItem("About", aboutKey),

      navItem("Projects", projectsKey),

      navItem("Services", servicesKey),

      navItem("Contact", contactKey),
    ],
  ),
),

            // ================= HOME =================
            Container(
              key: homeKey,

              height: 600,

              child: Padding(
                padding: const EdgeInsets.all(40),

                child: FadeTransition(
                  opacity: _fade,

                  child: SlideTransition(
                    position: _slide,

                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Expanded(child: _leftSide()),

                        const SizedBox(width: 40),

                        _rightSide(),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // ================= ABOUT =================
            Container(
              key: aboutKey, child: const AboutSection()),

          
            Container(key: projectsKey, child: const ProjectsSection()),

            // ================= SERVICES =================
            Container(
              key: servicesKey, 
              child: ServicesSection(),
              ),
             SizedBox(height: 80),

            // ================= CONTACT =================
            Container(key: contactKey, child: ContactSection()),
          ],
        ),
      ),
    );
  }

  // ================= LEFT SIDE =================

  Widget _leftSide() {
    return SizedBox(
      height: 350,

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          const Text(
            "Hello, I'm",

            style: TextStyle(color: Colors.white70, fontSize: 22),
          ),

          const SizedBox(height: 10),

          const Text(
            "Faraz Hussain",

            style: TextStyle(
              color: Colors.redAccent,

              fontSize: 60,

              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          // ================= ANIMATED ROLES =================
          SizedBox(
            height: 35,

            child: AnimatedTextKit(
              repeatForever: true,

              pause: const Duration(milliseconds: 500),

              animatedTexts: [
                FadeAnimatedText(
                  "Flutter Developer",

                  textStyle: const TextStyle(
                    fontSize: 22,

                    color: Colors.cyan,

                    fontWeight: FontWeight.w500,
                  ),

                  duration: const Duration(milliseconds: 1800),
                ),

                FadeAnimatedText(
                  "App Developer",

                  textStyle: const TextStyle(
                    fontSize: 22,

                    color: Colors.cyan,

                    fontWeight: FontWeight.w500,
                  ),

                  duration: const Duration(milliseconds: 1800),
                ),

                FadeAnimatedText(
                  "UI/UX Designer",

                  textStyle: const TextStyle(
                    fontSize: 22,

                    color: Colors.cyan,

                    fontWeight: FontWeight.w500,
                  ),

                  duration: const Duration(milliseconds: 1800),
                ),
              ],
            ),
          ),

          const SizedBox(height: 15),

          const SizedBox(
            width: 450,

            height: 140,

            child: Text(
              "I am a Flutter Developer passionate about building modern,\n"
              "high-performance and visually appealing mobile applications.\n"
              "I specialize in clean UI designs, smooth animations,\n"
              "responsive layouts and scalable Flutter applications.\n"
              "I create user-friendly experiences with efficient and maintainable code.",

              style: TextStyle(
                color: Colors.white70,

                fontSize: 15,

                height: 1.6,
              ),

              maxLines: 5,

              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  // ================= RIGHT SIDE =================

  Widget _rightSide() {
    return Container(
      height: 400,

      width: 400,

      decoration: BoxDecoration(
        shape: BoxShape.circle,

        boxShadow: [
          BoxShadow(color: Colors.cyan.withOpacity(0.4), blurRadius: 40),
        ],
      ),

      child: ClipRRect(
        borderRadius: BorderRadius.circular(200),

        child: Image.asset("assets/logo.png", fit: BoxFit.cover),
      ),
    );
  }
}
    
//         