import 'package:flutter/material.dart';
import '/core/resources/assets_manager.dart';
import '/core/resources/colors_manager.dart';
import '/core/resources/strings_manager.dart';
import '/ui/home/tabs/radio/radio_state_manager.dart';

class RadioTab extends StatefulWidget {
  const RadioTab({super.key});

  @override
  State<RadioTab> createState() => _RadioTabState();
}

class _RadioTabState extends State<RadioTab> {
  final RadioStateManager _radioStateManager = RadioStateManager();

  @override
  Widget build(BuildContext context) {
    final list = _radioStateManager.selectedTabIndex == 0
        ? _radioStateManager.radioTitles
        : _radioStateManager.reciterTitles;

    return SafeArea(
      child: Column(
        children: [
          Image.asset(AssetsManager.imageHeader),
          const SizedBox(height: 16),
          // Toggle Switch Between Radio and Reciters
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                color: ColorsManager.blackColor.withOpacity(0.6),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          _radioStateManager.selectTab(0);
                        });
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: _radioStateManager.selectedTabIndex == 0
                              ? ColorsManager.goldColor
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          StringsManager.radio,
                          style: TextStyle(
                            color: _radioStateManager.selectedTabIndex == 0
                                ? ColorsManager.blackColor
                                : ColorsManager.whiteColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          _radioStateManager.selectTab(1);
                        });
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: _radioStateManager.selectedTabIndex == 1
                              ? ColorsManager.goldColor
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          'Reciters',
                          style: TextStyle(
                            color: _radioStateManager.selectedTabIndex == 1
                                ? ColorsManager.blackColor
                                : ColorsManager.whiteColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Radio Cards List
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              itemCount: list.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                return buildRadioCard(list[index], index);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget buildRadioCard(String title, int index) {
    final bool isPlaying = _radioStateManager.isPlaying(index);
    final bool isMuted = _radioStateManager.isMuted(index);
    final bool isFavorite = _radioStateManager.isFavorite(index);

    return Container(
      height: 133,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: ColorsManager.goldColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: [
          // Background Vector Mosque Image
          Positioned.fill(
            child: Opacity(
              opacity: 0.15,
              child: Image.asset(
                AssetsManager.hadethMosque,
                fit: BoxFit.cover,
                alignment: Alignment.bottomCenter,
                errorBuilder: (context, error, stackTrace) => const SizedBox(),
              ),
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 8),
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: ColorsManager.blackColor,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: () {
                      setState(() {
                        _radioStateManager.toggleFavorite(index);
                      });
                    },
                    icon: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: ColorsManager.blackColor,
                      size: 26,
                    ),
                  ),
                  const SizedBox(width: 12),
                  IconButton(
                    onPressed: () {
                      setState(() {
                        _radioStateManager.togglePlay(index);
                      });
                    },
                    icon: Icon(
                      isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                      color: ColorsManager.blackColor,
                      size: 38,
                    ),
                  ),
                  const SizedBox(width: 12),
                  IconButton(
                    onPressed: () {
                      setState(() {
                        _radioStateManager.toggleMute(index);
                      });
                    },
                    icon: Icon(
                      isMuted ? Icons.volume_off_rounded : Icons.volume_up_rounded,
                      color: ColorsManager.blackColor,
                      size: 26,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}