// import 'package:equatable/equatable.dart';
//
// abstract class AuthEvent extends Equatable {
//   const AuthEvent();
//   @override List<Object> get props => [];
// }
//
// class AuthenticateInvigilator extends AuthEvent {
//   final String tagId;
//   const AuthenticateInvigilator(this.tagId);
// }
abstract class AuthEvent {}

class AuthenticateInvigilator extends AuthEvent {
  final String tagId;

  AuthenticateInvigilator(this.tagId);
}
