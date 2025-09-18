import 'dart:io';
import '../services/api_service.dart';

class ClassifierRepository {
  final ApiService apiService;
  ClassifierRepository(this.apiService);

  Future<Map<String, dynamic>> classify(File image) async {
    final data = await apiService.uploadImage(image);
    if (data.containsKey('prediction')) return data;
    throw Exception('Invalid response from server');
  }
}
