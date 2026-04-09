import '../../domain/entities/emergency_service_entity.dart';

class EmergencyServiceModel extends EmergencyServiceEntity {
  const EmergencyServiceModel({
    required super.id,
    required super.title,
    required super.subtitle,
    required super.iconPath,
    required super.type,
  });
}
