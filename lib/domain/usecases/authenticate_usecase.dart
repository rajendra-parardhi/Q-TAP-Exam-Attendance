import '../entities/invigilator.dart';
import '../repositories/auth_repository.dart';

class AuthenticateInvigilatorUseCase {
  final AuthRepository repository;

  AuthenticateInvigilatorUseCase(this.repository);

  Future<Invigilator> call(String tagId) {
    return repository.authenticateInvigilator(tagId);
  }
}
