import '../entities/webinar_entity.dart';

abstract class WebinarRepository {
  void submitWebinar(WebinarEntity webinar);
}
