import 'package:dartz/dartz.dart';
import 'package:firebase/core/errors/failures.dart';
import 'package:firebase/feature/auth/domain/entity/userEntity.dart';

abstract class AuthRepo {
  Future<Either<Failures, Userentity>> ctreateUserWithEmailAndPassowrd(
    String email,
    String password,
    String name,
  );

  Future<Either<Failures, Userentity>> signInWithEmailAndPassword(
    String email,
    String password,
  );
  Future addUserData({required Userentity user});
  Future saveUserData({required Userentity user});
  Future<Userentity> getuserData({required String uid});
}
