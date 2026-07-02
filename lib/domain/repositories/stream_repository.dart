import '../entities/stream_entity.dart';

abstract class StreamRepository {
  Future<List<StreamEntity>> getStreams({String? regionFilter});
}
