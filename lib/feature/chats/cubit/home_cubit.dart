import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase/feature/auth/data/model/userModel.dart';
import 'package:firebase/feature/auth/domain/entity/userEntity.dart';
import 'package:meta/meta.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  List<Userentity> allUsers = [];

  Future<void> getData() async {
    emit(HomeLoading());
    try {
      var result = await FirebaseFirestore.instance.collection('users').get();
      allUsers = result.docs.map((e) => Usermodel.fromJson(e.data())).toList();
      emit(HomeSuccess(users: allUsers));
    } catch (e) {
      emit(HomeFailure(errMessage: e.toString()));
    }
  }

  void search(String query) {
    List<Userentity> searchList = allUsers.where((element) {
      return element.name.toLowerCase().contains(query.toLowerCase()) ||
          element.email.toLowerCase().contains(query.toLowerCase());
    }).toList();
    emit(HomeSuccess(users: searchList));
  }
}
