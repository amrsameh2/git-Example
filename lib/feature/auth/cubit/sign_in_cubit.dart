import 'package:bloc/bloc.dart';
import 'package:firebase/feature/auth/domain/entity/repos/auth_repo.dart';
import 'package:firebase/feature/auth/domain/entity/userEntity.dart';
import 'package:meta/meta.dart';

part 'sign_in_state.dart';

class SignInCubit extends Cubit<SignInState> {
  SignInCubit(this.authRepo) : super(SignInInitial());
  final AuthRepo authRepo;
  Future<void> signIn({required String email, required String password}) async {
    emit(SigninLoading());

    var result = await authRepo.signInWithEmailAndPassword(email, password);
    result.fold(
      (Failures) => emit(SigninFailture(message: Failures.message)),
      (Userentity) => emit(SignInSuccess(userentity: Userentity)),
    );
  }
}
