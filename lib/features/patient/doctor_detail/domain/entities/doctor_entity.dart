class DoctorEntity {
  final String id;
  final String name;
  final String specialty;
  final double rating;
  final int reviewCount;
  final double price;
  final String imagePath;
  final int experienceYears;
  final String patientsCount;
  final String workingTime;
  final String language;
  final String biography;

  const DoctorEntity({
    required this.id,
    required this.name,
    required this.specialty,
    required this.rating,
    required this.reviewCount,
    required this.price,
    required this.imagePath,
    required this.experienceYears,
    required this.patientsCount,
    required this.workingTime,
    this.language = 'English',
    required this.biography,
  });
}
