import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:online_store/core/cache/cache_user_repo.dart';
import 'package:online_store/feature/auth/data/services/auth_services.dart';

part 'appauth_state.dart';

class AppauthCubit extends Cubit<AppauthState> {
  final AuthServices authServices = AuthServices();

  AppauthCubit() : super(AppauthInitial());

  Future<void> signUp({
    required String email,
    required String password,
    required String userName,
  }) async {
    emit(AppauthLoading());
    try {
      await authServices.signUp(
        email: email,
        password: password,
        userName: userName,
      );
      emit(AppauthSuccess());
      CacheUserRepo.login(true);
    } catch (e) {
      emit(AppauthError(message: e.toString()));
    }
  }

  Future<void> login({required String email, required String password}) async {
    emit(AppauthLoading());
    try {
      await authServices.login(email: email, password: password);
      emit(AppauthSuccess());
      CacheUserRepo.login(true);
    } catch (e) {
      emit(AppauthError(message: e.toString()));
    }
  }

  logOut() async {
    emit(AppauthLoading());
    await authServices.logOut();
    CacheUserRepo.logOut();
    emit(AppauthSuccess());
  }
}
