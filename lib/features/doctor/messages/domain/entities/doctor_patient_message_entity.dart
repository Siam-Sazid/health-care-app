class DoctorPatientMessageEntity {
  final String id;
  final String patientName;
  final String lastMessage;
  final String time;
  final int unreadCount;
  final String avatarPath;

  const DoctorPatientMessageEntity({
    required this.id,
    required this.patientName,
    required this.lastMessage,
    required this.time,
    required this.unreadCount,
    required this.avatarPath,
  });
}
