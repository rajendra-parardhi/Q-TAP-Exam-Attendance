
import 'package:qtap_attandance/data/api/api_service.dart';
import 'package:qtap_attandance/domain/entities/invigilator.dart';
import 'package:qtap_attandance/domain/repositories/auth_repository.dart';
import 'package:qtap_attandance/data/datasources/nfc_local_datasources.dart';

class AuthRepositoryImpl implements AuthRepository {
  final ApiService apiService;
  final NfcLocalDataSource nfcDataSource;

  AuthRepositoryImpl(this.apiService, this.nfcDataSource);

  @override
  Future<Invigilator> authenticateInvigilator(String tagId) async {
    final data = await apiService.getInvigilator(tagId);
    return Invigilator.fromJson(data);
  }
}

