enum ConsultationStatus { pending, completed }

class ConsultationEntity {
  final String id;
  final String patientName;
  final DateTime date;
  final double amount;
  final ConsultationStatus status;

  const ConsultationEntity({
    required this.id,
    required this.patientName,
    required this.date,
    required this.amount,
    required this.status,
  });
}
