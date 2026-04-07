class UserModel {
  final String? id;
  final String? name;
  final String? phone;
  final String? country;
  final String? gender;
  final int? age;

  const UserModel({
    this.id,
    this.name,
    this.phone,
    this.country,
    this.gender,
    this.age,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id: json['id']?.toString(),
        name: json['name']?.toString(),
        phone: json['phone']?.toString(),
        country: json['country']?.toString(),
        gender: json['gender']?.toString(),
        age: json['age'] as int?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'phone': phone,
        'country': country,
        'gender': gender,
        'age': age,
      };
}
