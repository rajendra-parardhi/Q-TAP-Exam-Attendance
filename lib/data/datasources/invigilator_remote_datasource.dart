
import 'package:qtap_attandance/data/api/api_service.dart' show ApiService;

class InvigilatorRemoteDataSource {
  final ApiService apiService;

  InvigilatorRemoteDataSource(this.apiService);

  Future<Map<String, dynamic>> authenticate(String tagId) {
    return apiService.getInvigilator(tagId);
  }
}
