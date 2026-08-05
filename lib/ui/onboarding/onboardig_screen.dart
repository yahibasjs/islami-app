import 'package:flutter/material.dart';
import '/core/resources/colors_manager.dart';
import '/core/resources/routes_manager.dart';
import '/core/resources/strings_manager.dart';
import '/ui/onboarding/onboarding_page_model.dart';
import '/ui/onboarding/onboarding_state_manager.dart';
import '../../core/resources/assets_manager.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final OnboardingStateManager _onboardingStateManager =
      OnboardingStateManager();

  final PageController _onboardingPageController = PageController();

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.sizeOf(context);

    return Scaffold(
      backgroundColor: ColorsManager.blackColor,
      body: SafeArea(
        child: Column(
          children: [
            Image.asset(AssetsManager.imageHeader),
            SizedBox(
              height: size.height * 0.63,
              child: PageView.builder(
                controller: _onboardingPageController,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) =>
                    buildOnboardingPage(_onboardingStateManager.pages[index]),
                itemCount: _onboardingStateManager.pages.length,
                onPageChanged: (index) {
                  setState(() {
                    _onboardingStateManager.currentIndex = index;
                  });
                },
              ),
            ),
            Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (_onboardingStateManager.currentIndex != 0)
                  TextButton(
                    onPressed: () {
                      setState(() {
                        _onboardingPageController.previousPage(
                          duration: Duration(milliseconds: 250),
                          curve: Curves.easeInOut,
                        );
                      });
                    },
                    child: Text(
                      StringsManager.back,
                      style: TextStyle(color: ColorsManager.goldColor),
                    ),
                  )
                else
                  SizedBox(width: 50),
                ...buildPageIndicator(
                  _onboardingStateManager.pages.length,
                  _onboardingStateManager.currentIndex,
                ),
                TextButton(
                  onPressed: () {
                    if (_onboardingStateManager.currentIndex ==
                        _onboardingStateManager.pages.length - 1) {
                      _onboardingStateManager.saveOnboardingFinish();
                      print('+++++++++++++++++ isOnboardingShown true');
                      Navigator.pushReplacementNamed(
                        context,
                        RoutesManager.homeRouteName,
                      );
                    } else {
                      setState(() {
                        _onboardingPageController.nextPage(
                          duration: Duration(milliseconds: 250),
                          curve: Curves.easeInOut,
                        );
                      });
                    }
                  },
                  child: Text(
                    (_onboardingStateManager.currentIndex ==
                            _onboardingStateManager.pages.length - 1)
                        ? StringsManager.finish
                        : StringsManager.next,
                    style: TextStyle(color: ColorsManager.goldColor),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget buildOnboardingPage(OnboardingPageModel model) {
    return Column(
      children: [
        Image.asset(model.image),
        Spacer(),
        Text(
          model.title,
          style: TextStyle(fontSize: 24, color: ColorsManager.goldColor),
        ),
        Text(
          model.message,
          style: TextStyle(fontSize: 20, color: ColorsManager.goldColor),
        ),
      ],
    );
  }

  List<Widget> buildPageIndicator(int pagesCount, int currentIndex) {
    return List.generate(
      pagesCount,
      (index) => AnimatedContainer(
        width: (currentIndex == index) ? 30 : 10,
        duration: Duration(milliseconds: 250),
        child: Container(
          height: 10,
          decoration: BoxDecoration(
            color: (currentIndex == index)
                ? ColorsManager.goldColor
                : ColorsManager.greyColor,
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
    );
  }
}
