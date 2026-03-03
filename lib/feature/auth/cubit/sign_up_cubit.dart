import 'package:bloc/bloc.dart';
import 'package:firebase/feature/auth/domain/entity/repos/auth_repo.dart';
import 'package:firebase/feature/auth/domain/entity/userEntity.dart';
import 'package:meta/meta.dart';

part 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit(this.authRepos) : super(SignUpInitial());
  final AuthRepo authRepos;
  Future<void> createWithEmailAndPassword(
    String email,
    String password,
    String name,
  ) async {
    emit(signUpLoading());
    final result = await authRepos.ctreateUserWithEmailAndPassowrd(
      email,
      password,
      name,
    );
    result.fold(
      (Failure) => emit(signUpFailure(message: Failure.message)),
      (userEntety) => emit(signUpSuccess(userentety: userEntety)),
    );
  }
}
