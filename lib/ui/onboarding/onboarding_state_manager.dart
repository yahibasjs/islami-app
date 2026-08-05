import 'package:islami_app/core/resources/assets_manager.dart';
import 'package:islami_app/core/resources/constants_manager.dart';
import 'package:islami_app/core/resources/strings_manager.dart';
import 'package:islami_app/ui/onboarding/onboarding_page_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingStateManager {
  late final SharedPreferencesAsync _sharedPreferences;

  List<OnboardingPageModel> pages = [
    OnboardingPageModel(
      AssetsManager.onboardingImage1,
      StringsManager.onboarding1Title,
      StringsManager.onboarding1Message,
    ),
    OnboardingPageModel(
      AssetsManager.onboardingImage2,
      StringsManager.onboarding2Title,
      StringsManager.onboarding2Message,
    ),
    OnboardingPageModel(
      AssetsManager.onboardingImage3,
      StringsManager.onboarding3Title,
      StringsManager.onboarding3Message,
    ),
    OnboardingPageModel(
      AssetsManager.onboardingImage4,
      StringsManager.onboarding4Title,
      StringsManager.onboarding4Message,
    ),
    OnboardingPageModel(
      AssetsManager.onboardingImage5,
      StringsManager.onboarding5Title,
      StringsManager.onboarding5Message,
    ),
  ];

  int currentIndex = 0;

  OnboardingStateManager() {
    init();
  }

  void init() async {
    _sharedPreferences = SharedPreferencesAsync();
  }

  void saveOnboardingFinish() {
    _sharedPreferences.setBool(ConstantsManager.onboardingShowStatusKey, true);
  }
}
