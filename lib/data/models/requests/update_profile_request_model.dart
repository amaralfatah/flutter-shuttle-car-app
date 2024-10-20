import 'dart:io';

class UpdateProfileRequestModel {
  String name;
  File? photo;

  UpdateProfileRequestModel({
    required this.name,
    this.photo,
  });
}
