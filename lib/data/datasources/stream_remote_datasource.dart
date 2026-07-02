import '../models/stream_model.dart';

class StreamRemoteDataSource {
  static const _mockStreams = [
    StreamModel(
      id: '1',
      streamerName: 'Sofia Chen',
      countryCode: 'PH',
      countryName: 'Philippines',
      imageUrl: 'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=600',
      viewerCount: 8200,
      profileImageUrl: 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=100',
    ),
    StreamModel(
      id: '2',
      streamerName: 'Emma Wilson',
      countryCode: 'IN',
      countryName: 'India',
      imageUrl: 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=600',
      viewerCount: 5400,
      profileImageUrl: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=100',
    ),
    StreamModel(
      id: '3',
      streamerName: 'Maria Santos',
      countryCode: 'BR',
      countryName: 'Brazil',
      imageUrl: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=600',
      viewerCount: 3200,
      profileImageUrl: 'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=100',
    ),
    StreamModel(
      id: '4',
      streamerName: 'Priya Sharma',
      countryCode: 'IN',
      countryName: 'India',
      imageUrl: 'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?w=600',
      viewerCount: 9100,
      profileImageUrl: 'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=100',
    ),
    StreamModel(
      id: '5',
      streamerName: 'Ana Costa',
      countryCode: 'BR',
      countryName: 'Brazil',
      imageUrl: 'https://images.unsplash.com/photo-1488426862026-3ee34a7d66df?w=600',
      viewerCount: 4700,
      profileImageUrl: 'https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?w=100',
    ),
    StreamModel(
      id: '6',
      streamerName: 'Lily Nguyen',
      countryCode: 'PH',
      countryName: 'Philippines',
      imageUrl: 'https://images.unsplash.com/photo-1525134479665-1beb78ae774f?w=600',
      viewerCount: 6800,
      profileImageUrl: 'https://images.unsplash.com/photo-1487412720507-e7ab37603c6f?w=100',
    ),
  ];

  Future<List<StreamModel>> fetchStreams({String? regionFilter}) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));

    if (regionFilter == null || regionFilter == 'Global') {
      return _mockStreams;
    }

    return _mockStreams
        .where((stream) => stream.countryName == regionFilter)
        .toList();
  }
}
