import 'package:flutter/foundation.dart';

import '../../domain/entities/stream_entity.dart';
import '../../domain/usecases/get_streams_usecase.dart';
enum HomeStatus { initial, loading, loaded, error }

class HomeViewModel extends ChangeNotifier {
  HomeViewModel(this._getStreamsUseCase);

  final GetStreamsUseCase _getStreamsUseCase;

  HomeStatus _status = HomeStatus.initial;
  List<StreamEntity> _streams = [];
  String? _errorMessage;

  int _selectedTabIndex = 0;
  int _selectedRegionIndex = 0;
  int _selectedNavIndex = 0;

  final List<String> tabs = const ['Stream', 'Hot', 'Follow'];
  final List<RegionFilter> regions = const [
    RegionFilter(label: 'Global', icon: '🌐'),
    RegionFilter(label: 'India', icon: '🇮🇳'),
    RegionFilter(label: 'Philippines', icon: '🇵🇭'),
    RegionFilter(label: 'Brazil', icon: '🇧🇷'),
  ];

  HomeStatus get status => _status;
  List<StreamEntity> get streams => _streams;
  String? get errorMessage => _errorMessage;
  int get selectedTabIndex => _selectedTabIndex;
  int get selectedRegionIndex => _selectedRegionIndex;
  int get selectedNavIndex => _selectedNavIndex;

  Future<void> loadStreams() async {
    _status = HomeStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final region = regions[_selectedRegionIndex].label;
      _streams = await _getStreamsUseCase(
        regionFilter: region == 'Global' ? null : region,
      );
      _status = HomeStatus.loaded;
    } catch (error) {
      _status = HomeStatus.error;
      _errorMessage = error.toString();
    }

    notifyListeners();
  }

  void selectTab(int index) {
    if (_selectedTabIndex == index) return;
    _selectedTabIndex = index;
    notifyListeners();
  }

  Future<void> selectRegion(int index) async {
    if (_selectedRegionIndex == index) return;
    _selectedRegionIndex = index;
    notifyListeners();
    await loadStreams();
  }

  void selectNavItem(int index) {
    if (_selectedNavIndex == index) return;
    _selectedNavIndex = index;
    notifyListeners();
  }
}

class RegionFilter {
  const RegionFilter({required this.label, required this.icon});

  final String label;
  final String icon;
}
