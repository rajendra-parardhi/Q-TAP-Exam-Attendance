

import 'package:get_it/get_it.dart';
import 'package:qtap_attandance/data/api/api_service.dart';
import 'package:qtap_attandance/data/datasources/invigilator_remote_datasource.dart';
import 'package:qtap_attandance/data/datasources/nfc_local_datasources.dart';
import 'package:qtap_attandance/data/repositories/attandance_repository_impl.dart';
import 'package:qtap_attandance/data/repositories/auth_repository_impl.dart';
import 'package:qtap_attandance/domain/repositories/attandance_repository.dart';
import 'package:qtap_attandance/domain/repositories/auth_repository.dart';
import 'package:qtap_attandance/domain/usecases/authenticate_usecase.dart';
import 'package:qtap_attandance/presentation/bloc/attandance_bloc.dart';
import 'package:qtap_attandance/presentation/bloc/auth/auth_bloc.dart';

final sl = GetIt.instance;

Future<void> setup() async {

  /// 🔹 API
  sl.registerLazySingleton(() => ApiService());

  /// 🔹 DATA SOURCES
  sl.registerLazySingleton(() => NfcLocalDataSource());
  // sl.registerLazySingleton(() => AttendanceRemoteDataSource());
  sl.registerLazySingleton(() => InvigilatorRemoteDataSource(sl()));

  /// 🔹 REPOSITORIES
  sl.registerLazySingleton<AuthRepository>(
        () => AuthRepositoryImpl(sl(), sl()),
  );

  sl.registerLazySingleton<AttendanceRepository>(
        () => AttendanceRepositoryImpl(sl()),
  );

  /// 🔹 USE CASES
  sl.registerLazySingleton(() => AuthenticateInvigilatorUseCase(sl()));

  /// 🔹 BLOCS
  sl.registerFactory(() => AuthBloc(sl()));
  sl.registerFactory(() => AttendanceBloc(sl()));
}
