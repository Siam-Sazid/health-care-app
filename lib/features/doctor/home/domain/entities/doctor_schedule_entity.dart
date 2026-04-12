class DoctorScheduleEntity {
  final String workingDay;
  final String workingTime;
  final List<String> slots;

  const DoctorScheduleEntity({
    required this.workingDay,
    required this.workingTime,
    required this.slots,
  });
}
