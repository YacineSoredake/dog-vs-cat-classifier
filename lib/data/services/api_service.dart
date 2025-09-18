import 'dart:io';
import 'package:dio/dio.dart';
import 'package:path/path.dart' as p;

class ApiService {
  final Dio _dio = Dio();

  Future<Map<String,dynamic>> uploadImage(File image) async {
    final fileName = p.basename(image.path);
    final formData = FormData.fromMap({
      'file': await MultipartFile.fromFile(image.path, filename: fileName),
    });

    final resp = await _dio.post(
      'https://db53fa16ca9f.ngrok-free.app/classifyImg',
      data: formData,
      options: Options(headers: {
        'Content-Type': 'multipart/form-data',
      }),
    );

    // Expect JSON map
    return Map<String, dynamic>.from(resp.data);
  }
}
