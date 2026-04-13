import '../../domain/entities/wallet_account_entity.dart';

class WalletAccountModel extends WalletAccountEntity {
  const WalletAccountModel({
    required super.id,
    required super.type,
    required super.label,
    required super.accountNumber,
    super.bankName,
  });
}
