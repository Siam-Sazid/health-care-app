import '../../domain/entities/consultation_entity.dart';
import '../../domain/entities/earning_entity.dart';

class EarningModel extends EarningEntity {
  const EarningModel({
    required super.availableBalance,
    required super.totalEarned,
    required super.paidOut,
    required super.recentConsultations,
  });
}
