enum EmergencyServiceType { ambulance, hospital, urgentCallback }

class EmergencyServiceEntity {
  final String id;
  final String title;
  final String subtitle;
  final String iconPath;
  final EmergencyServiceType type;

  const EmergencyServiceEntity({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.iconPath,
    required this.type,
  });
}
