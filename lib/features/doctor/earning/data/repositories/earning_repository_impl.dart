import '../../domain/entities/consultation_entity.dart';
import '../../domain/entities/earning_entity.dart';
import '../../domain/repositories/earning_repository.dart';
import '../models/consultation_model.dart';
import '../models/earning_model.dart';

class EarningRepositoryImpl implements EarningRepository {
  @override
  EarningEntity getEarnings() {
    return EarningModel(
      availableBalance: 10000,
      totalEarned: 15000,
      paidOut: 0,
      recentConsultations: [
        ConsultationModel(
          id: '1',
          patientName: 'John Doe',
          date: DateTime(2026, 4, 3),
          amount: 5000,
          status: ConsultationStatus.pending,
        ),
        ConsultationModel(
          id: '2',
          patientName: 'John Doe',
          date: DateTime(2026, 4, 3),
          amount: 5000,
          status: ConsultationStatus.pending,
        ),
        ConsultationModel(
          id: '3',
          patientName: 'John Doe',
          date: DateTime(2026, 4, 3),
          amount: 5000,
          status: ConsultationStatus.completed,
        ),
      ],
    );
  }

  @override
  void requestPayout({required double amount, required String method}) {
    // TODO: persist to backend
  }
}
