import 'package:firebase/core/errors/exception.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FireBaseAuthServices {
  Future deleteUser() async {
    await FirebaseAuth.instance.currentUser!.delete();
  }

  Future<User> createUserWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      return credential.user!;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        throw customException(message: 'The password provided is too weak');
      } else if (e.code == 'email-already-in-use') {
        throw customException(
          message: 'The account already exists for that email',
        );
      } else {
        throw customException(message: 'Something went wrong');
      }
    } catch (e) {
      throw customException(
        message: 'an error occurred, please try again later.',
      );
    }
  }

  Future<User> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return credential.user!;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        throw customException(message: 'No user found for that email');
      } else if (e.code == 'wrong-password') {
        throw customException(message: 'Wrong password provided for that user');
      } else if (e.code == 'network-request-faild') {
        throw customException(message: "تاكد من اتصالك بالانترنت");
      } else {
        throw customException(message: 'Something went wrong');
      }
    } catch (e) {
      throw customException(message: 'Something went wrong');
    }
  }
}
