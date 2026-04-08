import '../../domain/entities/lab_location_entity.dart';

class LabLocationModel extends LabLocationEntity {
  const LabLocationModel({
    required super.division,
    required super.district,
    required super.area,
    required super.serviceProvider,
  });
}
