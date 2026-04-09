import '../../domain/entities/ambulance_entity.dart';

class AmbulanceModel extends AmbulanceEntity {
  const AmbulanceModel({
    required super.id,
    required super.name,
    required super.driverName,
    required super.address,
    required super.phone,
  });
}
