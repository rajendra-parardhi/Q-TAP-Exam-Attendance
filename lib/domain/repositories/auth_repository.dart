import '../entities/invigilator.dart';

abstract class AuthRepository {
  Future<Invigilator> authenticateInvigilator(String tagId);
}
