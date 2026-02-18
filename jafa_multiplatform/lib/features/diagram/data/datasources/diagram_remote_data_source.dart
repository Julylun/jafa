import 'package:dio/dio.dart';
import '../../domain/models/node_model.dart';
import 'dart:developer' as developer; // Dùng để log chi tiết hơn khi cần thiết

abstract class DiagramRemoteDataSource {
  Future<List<NodeModel>> fetchNodes();
}

class DiagramRemoteDataSourceImpl implements DiagramRemoteDataSource {
  final Dio dio;

  DiagramRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<NodeModel>> fetchNodes() async {
    try {
      // Dio tự động decode JSON và validate status code (mặc định throw nếu không phải 2xx)
      final response = await dio.get('/node');

      if (response.data['code'] != 200) {
        throw Exception("API error: ${response.statusCode}");
      }

      if (response.data['result'] == null) {
        throw Exception("API error: Invalid data format");
      }

      developer.log("API Response: ${response.data}", name: 'API Response');
      //Check type of response.data 
      developer.log("Response Type: ${response.data}", name: 'Response Type');

      final List<dynamic> data = response.data['result'];
      developer.log("Decoded Data: $data", name: 'Decoded API Data');
      return data.map((json) => NodeModel.fromJson(json)).toList();
    } catch (e) {
      developer.log("Error fetching nodes: $e", level: 1000);
      rethrow;
    }
  }
}