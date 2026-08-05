import 'package:flutter/material.dart';
import 'package:islami_app/core/resources/assets_manager.dart';
import 'package:islami_app/core/resources/colors_manager.dart';
import 'package:islami_app/core/resources/strings_manager.dart';
import 'package:islami_app/ui/home/tabs/sebha/sebha_state_manager.dart';

class SebhaTab extends StatefulWidget {
  const SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab>{
  final SebhaStateManager _sebhaStateManager = SebhaStateManager();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AssetsManager.sebhaTabBackground),
        ),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Image.asset(AssetsManager.imageHeader),
              SizedBox(height: 20),
              Text(
                StringsManager.sebhaTitle,
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: ColorsManager.whiteColor,
                ),
              ),
              Stack(
                alignment: AlignmentGeometry.center,
                children: [
                  Padding(
                    padding: EdgeInsetsDirectional.only(
                      bottom: MediaQuery.of(context).size.height * 0.52,
                      start: MediaQuery.of(context).size.width * 0.07,
                    ),
                    child: Image.asset(AssetsManager.sebhaHead, height: 86),
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _sebhaStateManager.onSebhaClicked();
                      });
                    },
                    child: AnimatedRotation(
                      turns: _sebhaStateManager.turns,
                      duration: Duration(milliseconds: 250),
                      child: Image.asset(AssetsManager.sebhaBody),
                    ),
                  ),
                  Column(
                    children: [
                      Text(
                        _sebhaStateManager.azkar[_sebhaStateManager.zekrIndex],
                        style: TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          color: ColorsManager.whiteColor,
                        ),
                      ),
                      Text(
                        '${_sebhaStateManager.counter}',
                        style: TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          color: ColorsManager.whiteColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
