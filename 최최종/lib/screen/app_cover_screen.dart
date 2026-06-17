import 'dart:async';

import 'package:calender_sheduler/component/pixel_face.dart';
import 'package:calender_sheduler/component/pixel_widgets.dart';
import 'package:calender_sheduler/const/colors.dart';
import 'package:calender_sheduler/model/pressure_level.dart';
import 'package:calender_sheduler/screen/main_navigation_screen.dart';
import 'package:flutter/material.dart';

// 앱을 켰을 때 잠깐 보여 주는 표지 화면입니다.
class AppCoverScreen extends StatefulWidget {
  const AppCoverScreen({super.key});

  @override
  State<AppCoverScreen> createState() => _AppCoverScreenState();
}

class _AppCoverScreenState extends State<AppCoverScreen> {
  // true이면 표지를 보여 주고, false이면 실제 홈 화면으로 넘어갑니다.
  bool _showCover = true;

  @override
  void initState() {
    super.initState();
    // 1.2초 후 표지를 숨기고 메인 화면을 보여 줍니다.
    Timer(const Duration(milliseconds: 1200), () {
      if (mounted) {
        setState(() {
          _showCover = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // AnimatedSwitcher를 사용해 표지에서 홈으로 자연스럽게 전환합니다.
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 350),
      child: _showCover ? const _CoverView() : const MainNavigationScreen(),
    );
  }
}

// 표지 화면의 실제 디자인입니다.
class _CoverView extends StatelessWidget {
  const _CoverView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PixelBackground(
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Sparkle(color: Color(0xFFFFCF35), size: 30),
                    const SizedBox(height: 18),
                    SizedBox.square(
                      dimension: 168,
                      child: PixelFace(level: PressureLevel.caution),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      '또미루니',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: DdomiruniColors.navy,
                        fontSize: 44,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      '마감 압박도 체크 앱',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: DdomiruniColors.muted,
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 28),
                    Container(
                      width: 220,
                      height: 18,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          color: DdomiruniColors.lineBlue,
                          width: 2,
                        ),
                      ),
                      alignment: Alignment.centerLeft,
                      child: Container(
                        width: 160,
                        height: 14,
                        color: DdomiruniColors.activeBlue,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
