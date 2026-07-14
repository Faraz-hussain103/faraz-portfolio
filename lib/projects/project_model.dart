class ProjectModel {
  final String title;
  final String description;
  final String image;
  final List<String> images;   // 👈 add this
  final List<String> technologies;
  final String githubUrl;
  final String liveDemoUrl;
  final bool isFeatured;

  const ProjectModel({
    required this.title,
    required this.description,
    required this.image,
    required this.images,      // 👈 add this
    required this.technologies,
    required this.githubUrl,
    required this.liveDemoUrl,
    this.isFeatured = false,
  });
}