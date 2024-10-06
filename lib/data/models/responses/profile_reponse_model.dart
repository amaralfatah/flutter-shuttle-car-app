class ProfileResponseModel {
  final String? nik;
  final int officeId;
  final String name;
  final String email;
  final String phone;
  final String gender;
  final String? photo;
  final String? birthDate;
  final String role;
  final int? otp;

  ProfileResponseModel({
    this.nik,
    required this.officeId,
    required this.name,
    required this.email,
    required this.phone,
    required this.gender,
    this.photo,
    this.birthDate,
    required this.role,
    this.otp,
  });

  factory ProfileResponseModel.fromJson(Map<String, dynamic> json) {
    return ProfileResponseModel(
      nik: json["nik"] as String?, // Ensure this can be null
      officeId:
          json["office_id"] as int? ?? 0, // Provide a default value if null
      name: json["name"] as String? ?? '', // Provide a default value if null
      email: json["email"] as String? ?? '', // Provide a default value if null
      phone: json["phone"] as String? ?? '', // Provide a default value if null
      gender:
          json["gender"] as String? ?? '', // Provide a default value if null
      photo: json["photo"] as String?, // Ensure this can be null
      birthDate: json["birth_date"] as String?, // Ensure this can be null
      role: json["role"] as String? ?? '', // Provide a default value if null
      otp: json["otp"] as int?, // Ensure this can be null
    );
  }

  Map<String, dynamic> toJson() => {
        "nik": nik,
        "office_id": officeId,
        "name": name,
        "email": email,
        "phone": phone,
        "gender": gender,
        "photo": photo,
        "birth_date": birthDate,
        "role": role,
        "otp": otp,
      };
}
