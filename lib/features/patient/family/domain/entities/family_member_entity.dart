class FamilyMemberEntity {
  final String id;
  final String name;
  final String mobile;
  final String email;
  final int age;
  final String relationship;

  const FamilyMemberEntity({
    required this.id,
    required this.name,
    required this.mobile,
    required this.email,
    required this.age,
    required this.relationship,
  });

  bool get isSelf => relationship.toLowerCase() == 'self';
}
