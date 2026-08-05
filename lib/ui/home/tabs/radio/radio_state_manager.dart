class RadioStateManager {
  // 0: Radio, 1: Reciters
  int selectedTabIndex = 0;

  final List<String> radioTitles = [
    'Radio Ibrahim Al-Akdar',
    'Radio Al-Qaria Yassen',
    'Radio Ahmed Al-trabulsi',
    'Radio Addokali Mohammad Alalim',
  ];

  final List<String> reciterTitles = [
    'Ibrahim Al-Akdar',
    'Akram Al-Alaqmi',
    'Majed Al-Enezi',
    'Malik Shaibat Al-Hamd',
  ];

  final Map<int, bool> _playingStates = {};
  final Map<int, bool> _mutedStates = {};
  final Map<int, bool> _favoriteStates = {};

  void selectTab(int index) {
    selectedTabIndex = index;
  }

  bool isPlaying(int index) => _playingStates[index] ?? false;
  bool isMuted(int index) => _mutedStates[index] ?? false;
  bool isFavorite(int index) => _favoriteStates[index] ?? false;

  void togglePlay(int index) {
    _playingStates[index] = !isPlaying(index);
  }

  void toggleMute(int index) {
    _mutedStates[index] = !isMuted(index);
  }

  void toggleFavorite(int index) {
    _favoriteStates[index] = !isFavorite(index);
  }
}