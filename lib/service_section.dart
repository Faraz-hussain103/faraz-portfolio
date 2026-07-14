import 'package:flutter/material.dart';

class ServicesSection extends StatefulWidget {
  const ServicesSection({super.key});

  @override
  State<ServicesSection> createState() => _ServiceSectionState();
}


class _ServiceSectionState extends State<ServicesSection> {


  int hoverIndex = -1;

final List<Map<String, dynamic>> services = const [

{
"icon": Icons.phone_android,
"title": "Flutter App Development",
"description":
"Building modern, responsive, and high-performance mobile applications using Flutter and Dart with clean architecture, reusable components, and smooth user experiences.",
},

{
"icon": Icons.design_services,
"title": "UI/UX Implementation",
"description":
"Creating clean, attractive, and user-friendly interfaces with modern designs, smooth animations, responsive layouts, and better user experiences.",
},

{
"icon": Icons.api,
"title": "API Development & Integration",
"description":
"Developing and integrating REST APIs using Node.js and Express.js with Flutter applications for secure data communication and efficient application performance.",
},

{
"icon": Icons.storage,
"title": "Backend Development",
"description":
"Building scalable backend systems using Node.js, Express.js, and MongoDB with database management, server-side logic, and optimized data handling.",
},

{
"icon": Icons.cloud,
"title": "Firebase Integration",
"description":
"Implementing Firebase services including Authentication, Firestore Database, Cloud Storage, and real-time features to build secure and reliable applications.",
},

{
"icon": Icons.architecture,
"title": "App Architecture & Optimization",
"description":
"Creating well-structured applications using clean architecture principles, reusable code, performance optimization, and maintainable development practices.",
},

];


  @override
  Widget build(BuildContext context) {

    return Column(

      crossAxisAlignment: CrossAxisAlignment.start,

      children: [

        Center(
          child: const Text(
            "My Services",
            style: TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),


        const SizedBox(height: 30),


        GridView.builder(

          shrinkWrap: true,

          physics: const NeverScrollableScrollPhysics(),

          itemCount: services.length,


          gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(

            crossAxisCount: 3,

            crossAxisSpacing: 20,

            mainAxisSpacing: 20,

            childAspectRatio: 1.1,

          ),


          itemBuilder: (context, index) {


            final service = services[index];


            bool isHover = hoverIndex == index;


            return MouseRegion(

              onEnter: (_) {

                setState(() {

                  hoverIndex = index;

                });

              },


              onExit: (_) {

                setState(() {

                  hoverIndex = -1;

                });

              },


              child: AnimatedContainer(

                duration: const Duration(milliseconds: 300),


                transform: Matrix4.translationValues(

                  0,

                  isHover ? -10 : 0,

                  0,

                ),


                padding: const EdgeInsets.all(25),


                decoration: BoxDecoration(

                  color: const Color(0xff161B22),

                  borderRadius: BorderRadius.circular(20),


                  border: Border.all(

                    color: isHover

                        ? Colors.blueAccent

                        : Colors.white10,

                  ),


                  boxShadow: isHover

                      ? [

                          BoxShadow(

                            color: Colors.blueAccent.withOpacity(.3),

                            blurRadius: 20,

                            spreadRadius: 2,

                          )

                        ]

                      : [],

                ),



                child: Column(

                  crossAxisAlignment: CrossAxisAlignment.start,


                  children: [


                    Icon(

                      service["icon"],

                      color: Colors.blueAccent,

                      size: 35,

                    ),


                    const SizedBox(height: 20),


                    Text(

                      service["title"],

                      style: const TextStyle(

                        color: Colors.white,

                        fontSize: 18,

                        fontWeight: FontWeight.bold,

                      ),

                    ),


                    const SizedBox(height: 12),


                    Text(

                      service["description"],

                      style: const TextStyle(

                        color: Colors.white70,

                        height: 1.5,

                      ),

                    ),

                  ],

                ),

              ),

            );

          },

        ),

      ],

    );

  }
}