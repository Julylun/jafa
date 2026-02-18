import '../../domain/models/node_model.dart';
import '../datasources/diagram_remote_data_source.dart';

// Thông thường class này sẽ implements một Interface từ Domain Layer
// Ví dụ: class DiagramRepositoryImpl implements DiagramRepository
class DiagramRepositoryImpl {
  final DiagramRemoteDataSource remoteDataSource;

  DiagramRepositoryImpl({required this.remoteDataSource});

  Future<List<NodeModel>> getNodes() async {
    try {
      final result = await remoteDataSource.fetchNodes();
      
      // 3. Có thể lưu Cache vào Local Storage tại đây (Caching Strategy)
      
      return result;
    } catch (e) {
      if (e.toString().contains("SocketException")) {
        throw Exception("Lỗi kết nối mạng. Vui lòng kiểm tra internet.");
      } else if (e.toString().contains("401")) {
        throw Exception("Hết phiên đăng nhập.");
      } else {
        throw Exception("Unknown error: $e");
      }
    }
  }
}