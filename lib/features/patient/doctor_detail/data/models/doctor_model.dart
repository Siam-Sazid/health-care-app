import '../../domain/entities/doctor_entity.dart';

class DoctorModel extends DoctorEntity {
  const DoctorModel({
    required super.id,
    required super.name,
    required super.specialty,
    required super.rating,
    required super.reviewCount,
    required super.price,
    required super.imagePath,
    required super.experienceYears,
    required super.patientsCount,
    required super.workingTime,
    super.language = 'English',
    required super.biography,
  });
}
