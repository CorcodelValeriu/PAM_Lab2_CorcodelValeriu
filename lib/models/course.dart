class Course {
  final String id;
  final String title;
  final String provider;
  final String thumbnail;
  final double rating;
  final int enrolled;
  final int lectures;
  final String duration; // "4 Weeks"
  final bool certificate;
  final double price; // 35.0
  final double progress; // 0..1
  final String heroImage;
  final String description;
  final List<String> categories;
  final List<String> skills;

  Course({
    required this.id,
    required this.title,
    required this.provider,
    required this.thumbnail,
    required this.rating,
    required this.enrolled,
    required this.lectures,
    required this.duration,
    required this.certificate,
    required this.price,
    required this.progress,
    required this.heroImage,
    required this.description,
    required this.categories,
    required this.skills,
  });
}
