import 'package:firebase/feature/auth/domain/entity/userEntity.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Usermodel extends Userentity {
  Usermodel({required super.name, required super.email, required super.id});

  factory Usermodel.fromFireBaseUser(User user) {
    return Usermodel(
      name: user.displayName ?? '',
      email: user.email ?? ' ',
      id: user.uid,
    );
  }

  factory Usermodel.fromEntity(Userentity user) {
    return Usermodel(name: user.name, email: user.email, id: user.id);
  }

  factory Usermodel.fromJson(Map<String, dynamic> json) {
    return Usermodel(name: json['name'], email: json['email'], id: json['uid']);
  }
  toMap() {
    return {'name': name, 'email': email, 'uid': id};
  }
}
