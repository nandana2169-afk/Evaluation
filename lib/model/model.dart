class ProfileCategory {
  final int id;
  final String firstName;
  final String lastName;
  final int age;
  final String gender;
  final String email;
  final String phone;
  final String birthDate;
  final String image;

  ProfileCategory({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.age,
    required this.gender,
    required this.email,
    required this.phone,
    required this.birthDate,
    required this.image,
  });

  factory ProfileCategory.fromJson(Map<String, dynamic> json) {
    return ProfileCategory(
      id: json['id'],
      firstName: json['firstName'],
      lastName: json['lastName'],
      age: json['age'],
      gender: json['gender'],
      email: json['email'],
      phone: json['phone'],
      birthDate: json['birthDate'],
      image: json['image'],
    );
  }
}
