import '../entities/wallet_account_entity.dart';

abstract class WalletRepository {
  List<WalletAccountEntity> getAccounts();
  void addAccount(WalletAccountEntity account);
  void removeAccount(String id);
}
