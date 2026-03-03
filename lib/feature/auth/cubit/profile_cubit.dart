import 'package:bloc/bloc.dart';
import 'package:firebase/feature/auth/domain/entity/repos/auth_repo.dart';
import 'package:firebase/feature/auth/domain/entity/userEntity.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:meta/meta.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final AuthRepo authRepo;
  ProfileCubit(this.authRepo) : super(ProfileInitial());

  Future<void> getUserData() async {
    emit(ProfileLoading());
    try {
      String uid = FirebaseAuth.instance.currentUser!.uid;
      Userentity user = await authRepo.getuserData(uid: uid);
      emit(ProfileSuccess(user: user));
    } catch (e) {
      emit(ProfileFailure(errMessage: e.toString()));
    }
  }
}
