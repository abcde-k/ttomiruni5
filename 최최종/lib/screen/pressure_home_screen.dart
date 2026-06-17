import 'package:calender_sheduler/component/pixel_face.dart';
import 'package:calender_sheduler/component/pixel_widgets.dart';
import 'package:calender_sheduler/const/colors.dart';
import 'package:calender_sheduler/model/pressure_level.dart';
import 'package:calender_sheduler/model/study_task.dart';
import 'package:flutter/material.dart';

// 홈 화면입니다.
// 오늘의 압박도, 상태 얼굴, 상태 단계, 가장 임박한 마감을 한 화면에 보여 줍니다.
class PressureHomeScreen extends StatelessWidget {
  const PressureHomeScreen({
    super.key,
    required this.level,
    required this.activeTasks,
    required this.urgentTask,
    required this.today,
    required this.onTaskTap,
  });

  final PressureLevel level;
  final List<StudyTask> activeTasks;
  final StudyTask? urgentTask;
  final DateTime today;
  final ValueChanged<StudyTask> onTaskTap;

  @override
  Widget build(BuildContext context) {
    // LayoutBuilder로 실제 화면 높이를 읽어서 작은 화면에서도 스크롤 없이 맞춥니다.
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxHeight < 560;
        // 위쪽 제목, 상태 막대, 하단 카드가 차지하는 공간을 뺀 뒤 얼굴 크기를 정합니다.
        final heroSize = (constraints.maxHeight - (compact ? 248 : 288)).clamp(
          compact ? 150.0 : 220.0,
          compact ? 236.0 : 300.0,
        );

        return Column(
          key: key,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Sparkle(
                  color: const Color(0xFFFFCF35),
                  size: compact ? 18 : 22,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '오늘의 압박도',
                        style: TextStyle(
                          color: DdomiruniColors.navy,
                          fontWeight: FontWeight.w900,
                          fontSize: compact ? 27 : 32,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        level.subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: DdomiruniColors.muted,
                          fontWeight: FontWeight.w800,
                          fontSize: compact ? 14 : 17,
                        ),
                      ),
                    ],
                  ),
                ),
                _PixelSpeechBubble(level: level, compact: compact),
              ],
            ),
            SizedBox(height: compact ? 8 : 12),
            _PressureHero(level: level, size: heroSize),
            SizedBox(height: compact ? 6 : 10),
            LevelRail(activeLevel: level, compact: compact),
            const Spacer(),
            _UpcomingCard(
              activeTasks: activeTasks,
              urgentTask: urgentTask,
              today: today,
              compact: compact,
              onTap: urgentTask == null ? null : () => onTaskTap(urgentTask!),
            ),
          ],
        );
      },
    );
  }
}

// 큰 상태 얼굴을 중앙에 배치하는 영역입니다.
// 사용자가 의미를 알기 어렵다고 한 원형 게이지 선은 제거했습니다.
class _PressureHero extends StatelessWidget {
  const _PressureHero({required this.level, required this.size});

  final PressureLevel level;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox.square(
        dimension: size,
        child: PixelFace(level: level),
      ),
    );
  }
}

// 제목 오른쪽 말풍선입니다. 현재 압박도 색상으로 하트 색을 바꿉니다.
class _PixelSpeechBubble extends StatelessWidget {
  const _PixelSpeechBubble({required this.level, required this.compact});

  final PressureLevel level;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: compact ? 50 : 58,
      height: compact ? 44 : 50,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: DdomiruniColors.navy, width: 2),
      ),
      child: Center(
        child: Icon(
          Icons.favorite,
          color: level.textColor,
          size: compact ? 22 : 25,
        ),
      ),
    );
  }
}

// 가장 임박한 마감을 보여 주는 하단 카드입니다.
// 카드 전체를 누르면 해당 일정의 상세 정보 화면으로 이동합니다.
class _UpcomingCard extends StatelessWidget {
  const _UpcomingCard({
    required this.activeTasks,
    required this.urgentTask,
    required this.today,
    required this.onTap,
    required this.compact,
  });

  final List<StudyTask> activeTasks;
  final StudyTask? urgentTask;
  final DateTime today;
  final VoidCallback? onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    // urgentTask가 없을 때는 남은 마감이 없다는 안내 문구를 보여 줍니다.
    final urgent = urgentTask;
    return PixelCard(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: compact ? 48 : 56,
            height: compact ? 48 : 56,
            decoration: BoxDecoration(
              color: const Color(0xFFEAF6FF),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFF2B81D6), width: 2),
            ),
            child: Icon(
              Icons.alarm,
              color: const Color(0xFF1B70C9),
              size: compact ? 28 : 34,
            ),
          ),
          SizedBox(width: compact ? 12 : 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '예정된 마감 ${activeTasks.length}건',
                  style: const TextStyle(
                    color: DdomiruniColors.navy,
                    fontWeight: FontWeight.w900,
                    fontSize: 19,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  urgent == null
                      ? '현재 남은 마감이 없습니다.'
                      : '가장 임박한 마감은 ${urgent.dDayLabel(today)} 입니다.',
                  style: const TextStyle(
                    color: DdomiruniColors.muted,
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.chevron_right,
            color: DdomiruniColors.activeBlue,
            size: 34,
          ),
        ],
      ),
    );
  }
}
