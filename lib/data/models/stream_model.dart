import '../../domain/entities/stream_entity.dart';

class StreamModel {
  const StreamModel({
    required this.id,
    required this.streamerName,
    required this.countryCode,
    required this.countryName,
    required this.imageUrl,
    required this.viewerCount,
    required this.profileImageUrl,
  });

  factory StreamModel.fromJson(Map<String, dynamic> json) {
    return StreamModel(
      id: json['id'] as String,
      streamerName: json['streamerName'] as String,
      countryCode: json['countryCode'] as String,
      countryName: json['countryName'] as String,
      imageUrl: json['imageUrl'] as String,
      viewerCount: json['viewerCount'] as int,
      profileImageUrl: json['profileImageUrl'] as String,
    );
  }

  final String id;
  final String streamerName;
  final String countryCode;
  final String countryName;
  final String imageUrl;
  final int viewerCount;
  final String profileImageUrl;

  StreamEntity toEntity() {
    return StreamEntity(
      id: id,
      streamerName: streamerName,
      countryCode: countryCode,
      countryName: countryName,
      imageUrl: imageUrl,
      viewerCount: viewerCount,
      profileImageUrl: profileImageUrl,
    );
  }
}
