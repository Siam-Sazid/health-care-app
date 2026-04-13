import '../../domain/entities/wallet_account_entity.dart';
import '../../domain/repositories/wallet_repository.dart';

class WalletRepositoryImpl implements WalletRepository {
  final _accounts = <WalletAccountEntity>[];

  @override
  List<WalletAccountEntity> getAccounts() => List.unmodifiable(_accounts);

  @override
  void addAccount(WalletAccountEntity account) => _accounts.add(account);

  @override
  void removeAccount(String id) =>
      _accounts.removeWhere((a) => a.id == id);
}
