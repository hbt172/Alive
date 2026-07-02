import '../../domain/entities/stream_entity.dart';
import '../../domain/repositories/stream_repository.dart';
import '../datasources/stream_remote_datasource.dart';

class StreamRepositoryImpl implements StreamRepository {
  StreamRepositoryImpl(this._remoteDataSource);

  final StreamRemoteDataSource _remoteDataSource;

  @override
  Future<List<StreamEntity>> getStreams({String? regionFilter}) async {
    final streams = await _remoteDataSource.fetchStreams(
      regionFilter: regionFilter,
    );
    return streams.map((stream) => stream.toEntity()).toList();
  }
}
