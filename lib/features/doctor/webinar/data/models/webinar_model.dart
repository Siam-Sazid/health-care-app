import '../../domain/entities/webinar_entity.dart';

class WebinarModel extends WebinarEntity {
  const WebinarModel({
    required super.title,
    required super.date,
    required super.time,
    required super.description,
  });
}
