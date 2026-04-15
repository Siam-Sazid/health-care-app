enum RoleType { patient, doctor, diaspora }

class RoleEntity {
  final RoleType type;
  final String label;
  final String imagePath;

  const RoleEntity({
    required this.type,
    required this.label,
    required this.imagePath,
  });
}
