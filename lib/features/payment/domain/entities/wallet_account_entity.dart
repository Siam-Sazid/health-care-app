enum PayoutType { mobileMoney, bankAccount }

class WalletAccountEntity {
  final String id;
  final PayoutType type;
  final String label;
  final String accountNumber;
  final String? bankName;

  const WalletAccountEntity({
    required this.id,
    required this.type,
    required this.label,
    required this.accountNumber,
    this.bankName,
  });
}
