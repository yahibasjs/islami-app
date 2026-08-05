import 'dart:async';
import 'package:flutter/material.dart';
import '/core/resources/assets_manager.dart';
import '/core/resources/colors_manager.dart';
import '/core/resources/routes_manager.dart';

class SplashScreen extends StatefulWidget {
  final bool isOnboardingShow;

  const SplashScreen({super.key, required this.isOnboardingShow});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(milliseconds: 2500), () {
      if (mounted) {
        Navigator.pushReplacementNamed(
          context,
          widget.isOnboardingShow
              ? RoutesManager.homeRouteName
              : RoutesManager.onboardingRouteName,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.blackColor,
      body: Stack(
        alignment: Alignment.center,
        children: [

          Positioned.fill(
            child: Image.asset(
              AssetsManager.hadethBack,
              fit: BoxFit.cover,
            ),
          ),

          Center(
            child: Image.asset(
              AssetsManager.imageHeader,
              width: 220,
            ),
          ),
        ],
      ),
    );
  }
}