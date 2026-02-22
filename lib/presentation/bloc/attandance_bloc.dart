import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qtap_attandance/domain/repositories/attandance_repository.dart';
import 'package:qtap_attandance/presentation/bloc/attandance_event.dart';
import 'package:qtap_attandance/presentation/bloc/attandance_state.dart';


class AttendanceBloc
    extends Bloc<AttendanceEvent, AttendanceState> {

  final AttendanceRepository repository;

  AttendanceBloc(this.repository)
      : super(AttendanceInitial()) {

    on<MarkStudentByTagEvent>((event, emit) async {
      emit(AttendanceLoading());
      try {
        final student = await repository
            .markStudentByTag(event.tagId, event.body);
        emit(AttendanceSuccess(student));
      } catch (e) {
        emit(AttendanceFailure(e.toString()));
      }
    });

    on<MarkStudentManualEvent>((event, emit) async {
      emit(AttendanceLoading());
      try {
        final student = await repository
            .markStudentManual(event.studentId, event.body);
        emit(AttendanceSuccess(student));
      } catch (e) {
        emit(AttendanceFailure(e.toString()));
      }
    });
  }
}
