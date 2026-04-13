import 'consultation_entity.dart';

class EarningEntity {
  final double availableBalance;
  final double totalEarned;
  final double paidOut;
  final List<ConsultationEntity> recentConsultations;

  const EarningEntity({
    required this.availableBalance,
    required this.totalEarned,
    required this.paidOut,
    required this.recentConsultations,
  });
}
