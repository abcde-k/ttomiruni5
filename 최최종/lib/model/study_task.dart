import 'dart:math' as math;

import 'package:calender_sheduler/model/pressure_level.dart';
import 'package:flutter/material.dart';

// 사용자가 등록한 공부 일정 한 개를 표현하는 모델입니다.
// 제목, 마감일, 총 공부량, 완료한 공부량을 가지고 압박도를 계산합니다.
class StudyTask {
  const StudyTask({
    required this.id,
    required this.title,
    required this.deadline,
    required this.totalAmount,
    required this.doneAmount,
    required this.unit,
    required this.importance,
    required this.color,
    required this.icon,
  });

  final int id;
  final String title;
  final DateTime deadline;
  final double totalAmount;
  final double doneAmount;
  final String unit;
  final int importance;
  final Color color;
  final String icon;

  // 아직 남은 공부량입니다. 완료량이 더 커져도 음수가 되지 않게 막습니다.
  double get remainingAmount => math.max(0, totalAmount - doneAmount);

  // 남은 공부량이 없으면 완료된 일정으로 판단합니다.
  bool get isDone => remainingAmount <= 0;

  // 오늘부터 마감일까지 며칠 남았는지 계산합니다.
  int dDay(DateTime today) {
    return dateOnly(deadline).difference(dateOnly(today)).inDays;
  }

  // 하루 공부량 계산에서 0으로 나누는 상황을 막기 위해 최소 1일로 계산합니다.
  int workDaysLeft(DateTime today) {
    return math.max(1, dDay(today));
  }

  // 지금부터 마감일까지 매일 해야 하는 공부량입니다.
  double dailyNeed(DateTime today) {
    if (remainingAmount <= 0) {
      return 0;
    }
    return remainingAmount / workDaysLeft(today);
  }

  // 오늘 공부를 미뤘을 때 내일부터 매일 해야 하는 공부량입니다.
  double delayedDailyNeed(DateTime today) {
    if (remainingAmount <= 0) {
      return 0;
    }
    return remainingAmount / math.max(1, workDaysLeft(today) - 1);
  }

  // 남은 기간, 남은 공부량, 중요도를 점수로 바꿔 압박도 단계를 결정합니다.
  PressureLevel pressureLevel(DateTime today) {
    if (remainingAmount <= 0) {
      return PressureLevel.godLife;
    }

    final dDayValue = dDay(today);
    if (dDayValue < 0) {
      return PressureLevel.disaster;
    }

    // 마감이 가까울수록 urgency가 커지고, 하루 공부량과 중요도가 높을수록 load가 커집니다.
    final urgency = 1.8 / math.max(1, dDayValue + 1);
    final load = dailyNeed(today) * (0.55 + importance * 0.22);
    final score = urgency + load;

    // 점수 구간별로 갓생 -> 여유 -> 주의 -> 위기 -> 재난 순서로 분류합니다.
    if (score < 0.85) {
      return PressureLevel.godLife;
    }
    if (score < 1.45) {
      return PressureLevel.relaxed;
    }
    if (score < 3.05) {
      return PressureLevel.caution;
    }
    if (score < 4.8) {
      return PressureLevel.crisis;
    }
    return PressureLevel.disaster;
  }

  // D-2, D-DAY, D+1처럼 마감 표시용 문자열을 만듭니다.
  String dDayLabel(DateTime today) {
    final value = dDay(today);
    if (value > 0) {
      return 'D-$value';
    }
    if (value == 0) {
      return 'D-DAY';
    }
    return 'D+${value.abs()}';
  }

  // 공부 진행량만 바꾼 새 StudyTask를 만들 때 사용합니다.
  // 모델을 직접 수정하지 않고 새 값으로 교체하면 setState에서 화면 갱신이 명확합니다.
  StudyTask copyWith({double? doneAmount}) {
    return StudyTask(
      id: id,
      title: title,
      deadline: deadline,
      totalAmount: totalAmount,
      doneAmount: doneAmount ?? this.doneAmount,
      unit: unit,
      importance: importance,
      color: color,
      icon: icon,
    );
  }
}

// 여러 일정 중 가장 높은 압박도 단계를 홈 화면의 대표 압박도로 사용합니다.
PressureLevel calculateOverallLevel(
  List<StudyTask> activeTasks,
  DateTime today,
) {
  if (activeTasks.isEmpty) {
    return PressureLevel.godLife;
  }

  final worstIndex = activeTasks
      .map((task) => task.pressureLevel(today).index)
      .reduce(math.max);

  return PressureLevel.values[worstIndex];
}
