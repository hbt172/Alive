import '../entities/stream_entity.dart';
import '../repositories/stream_repository.dart';

class GetStreamsUseCase {
  const GetStreamsUseCase(this._repository);

  final StreamRepository _repository;

  Future<List<StreamEntity>> call({String? regionFilter}) {
    return _repository.getStreams(regionFilter: regionFilter);
  }
}
