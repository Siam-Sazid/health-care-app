import '../entities/earning_entity.dart';

abstract class EarningRepository {
  EarningEntity getEarnings();
  void requestPayout({required double amount, required String method});
}
