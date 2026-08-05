
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '/core/resources/routes_manager.dart';
import '/core/resources/constants_manager.dart';
import '/ui/hadeth_details/screen/hadeth_details_screen.dart';
import '/ui/home/screen/home_screen.dart';
import '/ui/onboarding/onboardig_screen.dart';
import '/ui/onboarding/splash_screen.dart';
import '/ui/sura_details/screen/sura_details_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final sharedPrefs = SharedPreferencesAsync();
  bool isOnboardingShown =
      await sharedPrefs.getBool(ConstantsManager.onboardingShowStatusKey) ??
          false;

  runApp(MyApp(isOnboardingShow: isOnboardingShown));
}

class MyApp extends StatelessWidget {
  final bool isOnboardingShow;

  const MyApp({super.key, required this.isOnboardingShow});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Islami App',
      debugShowCheckedModeBanner: false,
      initialRoute: RoutesManager.splashRouteName,
      routes: {
        RoutesManager.splashRouteName: (_) =>
            SplashScreen(isOnboardingShow: isOnboardingShow),
        RoutesManager.homeRouteName: (_) => HomeScreen(),
        RoutesManager.hadethDetailsRouteName: (_) => const HadethDetailsScreen(),
        RoutesManager.suraDetailsRouteName: (_) =>  SuraDetailsScreen(),
        RoutesManager.onboardingRouteName: (_) => const OnboardingScreen(),
      },
    );
  }
}