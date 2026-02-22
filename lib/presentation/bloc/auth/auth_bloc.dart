// import 'package:flutter_bloc/flutter_bloc.dart';
// import '../../../domain/usecases/authenticate_usecase.dart';
// import 'auth_event.dart';
// import 'auth_state.dart';
//
// class AuthBloc extends Bloc<AuthEvent, AuthState> {
//   final AuthenticateInvigilatorUseCase authenticateUseCase;
//
//   AuthBloc(this.authenticateUseCase) : super(AuthInitial()) {
//     on<AuthenticateInvigilator>(_onAuthenticate);
//   }
//
//   void _onAuthenticate(AuthenticateInvigilator event, Emitter<AuthState> emit) async {
//     emit(AuthLoading());
//     try {
//       final invigilator = await authenticateUseCase(event.tagId);
//       emit(AuthSuccess(invigilator));
//     } catch (e) {
//       emit(AuthFailure(e.toString().replaceAll('Exception: ', '')));
//     }
//   }
// }

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qtap_attandance/data/api/api_service.dart';
import 'package:qtap_attandance/domain/entities/invigilator.dart';
import 'package:qtap_attandance/presentation/bloc/auth/auth_event.dart';
import 'package:qtap_attandance/presentation/bloc/auth/auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final ApiService apiService;

  AuthBloc(this.apiService) : super(AuthInitial()) {
    on<AuthenticateInvigilator>((event, emit) async {
      emit(AuthLoading());

      try {
        final json = await apiService.getInvigilator(event.tagId);
        final invigilator = Invigilator.fromJson(json);
        emit(AuthSuccess(invigilator));
      } catch (e) {
        emit(AuthFailure(e.toString()));
      }
    });
  }
}
