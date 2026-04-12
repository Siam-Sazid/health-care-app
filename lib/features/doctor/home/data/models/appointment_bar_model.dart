import 'package:flutter/material.dart';
import '../../domain/entities/appointment_bar_entity.dart';

class AppointmentBarModel extends AppointmentBarEntity {
  const AppointmentBarModel({
    required super.day,
    required super.value,
    required super.color,
  });
}
