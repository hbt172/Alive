class StreamEntity {
  const StreamEntity({
    required this.id,
    required this.streamerName,
    required this.countryCode,
    required this.countryName,
    required this.imageUrl,
    required this.viewerCount,
    required this.profileImageUrl,
  });

  final String id;
  final String streamerName;
  final String countryCode;
  final String countryName;
  final String imageUrl;
  final int viewerCount;
  final String profileImageUrl;

  String get formattedViewerCount {
    if (viewerCount >= 1000) {
      final value = viewerCount / 1000;
      return '${value.toStringAsFixed(value >= 10 ? 0 : 1)}K';
    }
    return viewerCount.toString();
  }
}
