import 'package:dio/dio.dart';
import 'package:doc_tick/core/networking/api_services.dart';
import 'package:doc_tick/core/networking/dio_factory.dart';
import 'package:doc_tick/features/login/data/repos/login_repo.dart';
import 'package:doc_tick/features/login/logic/login_cubit.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

Future<void> setupGetIt() async {
  // Dio & ApiServices
  Dio dio = DioFactory.getDio();
  getIt.registerLazySingleton<ApiServices>(() => ApiServices(dio));
  // login
  getIt.registerLazySingleton<LoginRepo>(() => LoginRepo(apiServices: getIt()));
  getIt.registerLazySingleton<LoginCubit>(() => LoginCubit(loginRepo: getIt()));
}
