import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:firebase/core/errors/exception.dart';
import 'package:firebase/core/errors/failures.dart';
import 'package:firebase/core/services/data_services.dart';
import 'package:firebase/core/services/fire_base_auth_services.dart';
import 'package:firebase/core/utiles/back_end_point.dart';
import 'package:firebase/feature/auth/data/model/userModel.dart';
import 'package:firebase/feature/auth/domain/entity/repos/auth_repo.dart';
import 'package:firebase/feature/auth/domain/entity/userEntity.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthrepoImp extends AuthRepo {
  FireBaseAuthServices fireBaseAuthServices;
  final DataServices dataServices;
  AuthrepoImp({required this.fireBaseAuthServices, required this.dataServices});
  @override
  Future<Either<Failures, Userentity>> ctreateUserWithEmailAndPassowrd(
    String email,
    String password,
    String name,
  ) async {
    User? user;
    try {
      user = await fireBaseAuthServices.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      var userEntity = Userentity(name: name, email: email, id: user.uid);
      await addUserData(user: userEntity);
      return Right(userEntity);
    } on customException catch (e) {
      if (user != null) {
        await fireBaseAuthServices.deleteUser();
      }
      return Left(serverFailure(message: '${e.message}'));
    } catch (e) {
      if (user != null) {
        await fireBaseAuthServices.deleteUser();
      }
      log('SignUp Error: ${e.toString()}');
      return Left(serverFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failures, Userentity>> signInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      var user = await fireBaseAuthServices.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      var userEntity = await getuserData(uid: user.uid);
      return Right(userEntity);
    } on customException catch (e) {
      return left(serverFailure(message: e.message));
    } catch (e) {
      return left(serverFailure(message: e.toString()));
    }
  }

  @override
  Future addUserData({required Userentity user}) async {
    await dataServices.addData(
      path: BackendEndpoint.addUserData,
      data: Usermodel.fromEntity(user).toMap(),
      documentId: user.id,
    );
  }

  @override
  Future<Userentity> getuserData({required String uid}) async {
    var data = await dataServices.getData(
      path: BackendEndpoint.getUserData,
      documentId: uid,
    );
    return Usermodel.fromJson(data);
  }

  @override
  Future saveUserData({required Userentity user}) {
    // TODO: implement saveUserData
    throw UnimplementedError();
  }
}
