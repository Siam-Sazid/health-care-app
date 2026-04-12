import '../../domain/entities/doctor_schedule_entity.dart';

class DoctorScheduleModel extends DoctorScheduleEntity {
  const DoctorScheduleModel({
    required super.workingDay,
    required super.workingTime,
    required super.slots,
  });
}
