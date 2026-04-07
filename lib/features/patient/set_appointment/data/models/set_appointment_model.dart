import '../../domain/entities/family_member_entity.dart';
import '../../domain/entities/set_appointment_entity.dart';

class SetAppointmentModel extends SetAppointmentEntity {
  const SetAppointmentModel({
    required super.doctorId,
    required super.doctorName,
    required super.specialty,
    required super.doctorImagePath,
    required super.consultationFee,
    required super.selectedDate,
    required super.selectedTime,
    required super.selectedMember,
    required super.contactNumber,
    required super.problem,
    super.medicalDocumentPath,
  });

  Map<String, dynamic> toJson() => {
        'doctorId': doctorId,
        'doctorName': doctorName,
        'specialty': specialty,
        'consultationFee': consultationFee,
        'selectedDate': selectedDate.toIso8601String(),
        'selectedTime': selectedTime,
        'contactNumber': contactNumber,
        'problem': problem,
        'medicalDocumentPath': medicalDocumentPath,
      };

  SetAppointmentModel copyWith({
    String? doctorId,
    String? doctorName,
    String? specialty,
    String? doctorImagePath,
    double? consultationFee,
    DateTime? selectedDate,
    String? selectedTime,
    FamilyMemberEntity? selectedMember,
    String? contactNumber,
    String? problem,
    String? medicalDocumentPath,
  }) {
    return SetAppointmentModel(
      doctorId: doctorId ?? this.doctorId,
      doctorName: doctorName ?? this.doctorName,
      specialty: specialty ?? this.specialty,
      doctorImagePath: doctorImagePath ?? this.doctorImagePath,
      consultationFee: consultationFee ?? this.consultationFee,
      selectedDate: selectedDate ?? this.selectedDate,
      selectedTime: selectedTime ?? this.selectedTime,
      selectedMember: selectedMember ?? this.selectedMember,
      contactNumber: contactNumber ?? this.contactNumber,
      problem: problem ?? this.problem,
      medicalDocumentPath: medicalDocumentPath ?? this.medicalDocumentPath,
    );
  }
}
