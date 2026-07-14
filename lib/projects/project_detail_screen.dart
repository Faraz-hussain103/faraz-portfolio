import 'package:flutter/material.dart';

import 'project_model.dart';

class ProjectDetailScreen extends StatelessWidget {
  final ProjectModel project;

  const ProjectDetailScreen({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0D1117),

      appBar: AppBar(
        backgroundColor: const Color(0xff161B22),
        title: Text(
          project.title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // Project Image

            // Project Images
            // Project Images
            Column(
              children: project.images.map((img) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 20),

                  width: double.infinity,
                  height: 300,

                  decoration: BoxDecoration(
                    color: const Color(0xff161B22),
                    borderRadius: BorderRadius.circular(20),
                  ),

                  clipBehavior: Clip.antiAlias,

                  child: Image.asset(
                    img,

                    width: double.infinity,
                    height: 300,

                    fit: BoxFit.contain,

                    errorBuilder: (context, error, stackTrace) {
                      return const Center(
                        child: Text(
                          "Image not found",
                          style: TextStyle(color: Colors.white),
                        ),
                      );
                    },
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 25),

            // Title
            Text(
              project.title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            // Description
            Text(
              project.description,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 16,
                height: 1.6,
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "Technologies Used",
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Wrap(
              spacing: 10,
              runSpacing: 10,

              children: project.technologies.map((tech) {
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),

                  decoration: BoxDecoration(
                    color: Colors.blueAccent.withOpacity(.15),
                    borderRadius: BorderRadius.circular(30),
                  ),

                  child: Text(
                    tech,
                    style: const TextStyle(color: Colors.blueAccent),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 30),

            // Buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {},

                    icon: const Icon(Icons.code),

                    label: const Text("GitHub"),
                  ),
                ),

                const SizedBox(width: 15),

                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {},

                    icon: const Icon(Icons.open_in_new),

                    label: const Text("Live Demo"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
