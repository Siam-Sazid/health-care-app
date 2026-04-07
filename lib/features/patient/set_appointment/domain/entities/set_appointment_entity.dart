import 'family_member_entity.dart';

class SetAppointmentEntity {
  final String doctorId;
  final String doctorName;
  final String specialty;
  final String doctorImagePath;
  final double consultationFee;
  final DateTime selectedDate;
  final String selectedTime;
  final FamilyMemberEntity selectedMember;
  final String contactNumber;
  final String problem;
  final String? medicalDocumentPath;

  const SetAppointmentEntity({
    required this.doctorId,
    required this.doctorName,
    required this.specialty,
    required this.doctorImagePath,
    required this.consultationFee,
    required this.selectedDate,
    required this.selectedTime,
    required this.selectedMember,
    required this.contactNumber,
    required this.problem,
    this.medicalDocumentPath,
  });
}
