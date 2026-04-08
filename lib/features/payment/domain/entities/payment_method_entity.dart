class PaymentMethodEntity {
  final String id;
  final String name;
  final String imagePath;
  final double? iconSize;

  const PaymentMethodEntity({
    required this.id,
    required this.name,
    required this.imagePath,
    this.iconSize,
  });
}
