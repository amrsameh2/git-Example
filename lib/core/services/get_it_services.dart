import 'package:firebase/core/services/data_services.dart';
import 'package:firebase/core/services/fire_base_auth_services.dart';
import 'package:firebase/core/services/firestore_services.dart';
import 'package:firebase/feature/auth/data/repo/authRepo_imp.dart';
import 'package:firebase/feature/auth/domain/entity/repos/auth_repo.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void setup() {
  getIt.registerSingleton<FireBaseAuthServices>(FireBaseAuthServices());
  getIt.registerSingleton<DataServices>(FirestoreServices());
  getIt.registerSingleton<AuthRepo>(
    AuthrepoImp(
      fireBaseAuthServices: getIt<FireBaseAuthServices>(),
      dataServices: getIt<DataServices>(),
    ),
  );
}