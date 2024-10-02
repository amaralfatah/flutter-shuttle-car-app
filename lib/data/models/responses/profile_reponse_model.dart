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

  factory ProfileResponseModel.fromJson(Map<String, dynamic> json) =>
      ProfileResponseModel(
        nik: json["nik"] as String?,
        officeId: json["office_id"] as int,
        name: json["name"] as String,
        email: json["email"] as String,
        phone: json["phone"] as String,
        gender: json["gender"] as String,
        photo: json["photo"] as String?,
        birthDate: json["birth_date"] as String?,
        role: json["role"] as String,
        otp: json["otp"] as int?,
      );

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
