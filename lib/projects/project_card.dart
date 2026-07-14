import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'project_model.dart';
import 'project_detail_screen.dart';

class ProjectCard extends StatefulWidget {
  final ProjectModel project;

  const ProjectCard({super.key, required this.project});

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool isHovering = false;
  Future<void> openGithub(String url) async {
    final Uri uri = Uri.parse(url);

    if (await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      return;
    } else {
      throw Exception("Could not launch $url");
    }
  }

  Future<void> openLiveDemo(String url) async {
    final Uri uri = Uri.parse(url);

    if (await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      return;
    } else {
      throw Exception("Could not launch $url");
    }
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) {
        setState(() {
          isHovering = true;
        });
      },
      onExit: (_) {
        setState(() {
          isHovering = false;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        width: 360,

        transform: Matrix4.identity()..translate(0.0, isHovering ? -12.0 : 0.0),

        decoration: BoxDecoration(
          color: const Color(0xff161B22),

          borderRadius: BorderRadius.circular(24),

          border: Border.all(
            color: isHovering ? Colors.blueAccent : Colors.white12,
            width: 2,
          ),

          boxShadow: [
            BoxShadow(
              color: isHovering
                  ? Colors.blueAccent.withOpacity(.30)
                  : Colors.black26,
              blurRadius: isHovering ? 35 : 12,
              spreadRadius: isHovering ? 2 : 0,
              offset: const Offset(0, 10),
            ),
          ],
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ================= IMAGE =================
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(22),
              ),
              child: Stack(
                children: [
                  Image.asset(
                    widget.project.image,
                    width: double.infinity,
                    height: 250,
                    fit: BoxFit.cover,
                  ),

                  Container(
                    width: double.infinity,
                    height: 250,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Colors.black54],
                      ),
                    ),
                  ),

                  if (widget.project.isFeatured)
                    Positioned(
                      top: 16,
                      right: 16,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.orange,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: const Text(
                          "FEATURED",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 11,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ================= TITLE =================
                  Text(
                    widget.project.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 14),

                  // ================= DESCRIPTION =================
                  Text(
                    widget.project.description,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                      height: 1.6,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ================= TECHNOLOGY CHIPS =================
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: widget.project.technologies.map((tech) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.blueAccent.withOpacity(.15),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Text(
                          tech,
                          style: const TextStyle(
                            color: Colors.blueAccent,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 24),

                  // Buttons will be added in Part 2
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ProjectDetailScreen(
                                  project: widget.project,
                                ),
                              ),
                            );
                          },
                          icon: const Icon(
                            Icons.visibility,
                            color: Colors.white,
                            size: 18,
                          ),
                          label: const Text(
                            "View Product",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Colors.blueAccent),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),

                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            openLiveDemo(widget.project.liveDemoUrl);
                          },
                          icon: const Icon(Icons.open_in_new, size: 18),
                          label: const Text(
                            "Live Demo",
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blueAccent,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),



                  // ================= BUTTONS =================
// Row(
//   children: [
//     Expanded(
//       child: OutlinedButton.icon(
//         onPressed: () {
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) => ProjectDetailScreen(
//                 project: widget.project,
//               ),
//             ),
//           );
//         },
//         icon: const Icon(
//           Icons.visibility,
//           color: Colors.white,
//           size: 18,
//         ),
//         label: const Text(
//           "View Product",
//           style: TextStyle(
//             color: Colors.white,
//             fontWeight: FontWeight.w600,
//           ),
//         ),
//         style: OutlinedButton.styleFrom(
//           side: const BorderSide(
//             color: Colors.blueAccent,
//           ),
//           padding: const EdgeInsets.symmetric(
//             vertical: 14,
//           ),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(12),
//           ),
//         ),
//       ),
//     ),
//   ],
// ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
