import 'package:calender_sheduler/model/pressure_level.dart';
import 'package:flutter/material.dart';

// 압박도 상태를 얼굴 캐릭터로 그리는 위젯입니다.
// 이미지 파일 대신 CustomPainter를 사용해서 크기에 맞게 선명하게 다시 그립니다.
class PixelFace extends StatelessWidget {
  const PixelFace({super.key, required this.level, this.small = false});

  // 어떤 압박도 단계의 얼굴을 그릴지 결정합니다.
  final PressureLevel level;

  // 하단 상태 막대에서는 작은 아이콘으로 쓰기 때문에 일부 장식을 줄입니다.
  final bool small;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: PixelFacePainter(level: level, small: small),
    );
  }
}

// 얼굴을 실제로 캔버스에 그리는 클래스입니다.
// 몸통은 부드러운 원형 그라데이션으로 만들고, 눈/입/볼은 네모난 선으로 그려 비트맵 느낌을 냅니다.
class PixelFacePainter extends CustomPainter {
  const PixelFacePainter({required this.level, required this.small});

  final PressureLevel level;
  final bool small;

  @override
  void paint(Canvas canvas, Size size) {
    final side = size.shortestSide;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = side * (small ? 0.38 : 0.42);
    final faceRect = Rect.fromCircle(center: center, radius: radius);

    // 부드러운 비트맵 느낌을 위해 얼굴 안쪽은 그라데이션 원으로 칠합니다.
    final facePaint = Paint()
      ..isAntiAlias = true
      ..shader = RadialGradient(
        center: const Alignment(-0.35, -0.45),
        radius: 0.95,
        colors: [
          Color.lerp(level.faceColor, Colors.white, 0.45)!,
          level.faceColor,
          Color.lerp(level.faceColor, level.borderColor, 0.18)!,
        ],
        stops: const [0, 0.72, 1],
      ).createShader(faceRect);

    canvas.drawCircle(center, radius, facePaint);

    // 가장자리는 진한 색으로 한 번 둘러서 작은 크기에서도 형태가 또렷하게 보이게 합니다.
    final borderPaint = Paint()
      ..isAntiAlias = true
      ..color = level.borderColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = side * (small ? 0.032 : 0.025);
    canvas.drawCircle(center, radius, borderPaint);

    _drawAccessories(canvas, side, center, radius);
    _drawHighlights(canvas, side, center, radius);
    _drawFaceParts(canvas, side, center, radius);
  }

  // 화면 비율과 관계없이 같은 위치에 그리기 위해 얼굴 중심 기준 좌표로 변환합니다.
  Offset _point(Offset center, double radius, double dx, double dy) {
    return Offset(center.dx + radius * dx, center.dy + radius * dy);
  }

  // 네모난 픽셀 조각을 그리는 도우미입니다.
  void _pixel(
    Canvas canvas,
    Offset center,
    double radius,
    double dx,
    double dy,
    double width,
    double height,
    Color color,
  ) {
    final block = radius / 12;
    final point = _point(center, radius, dx, dy);
    canvas.drawRect(
      Rect.fromCenter(
        center: point,
        width: block * width,
        height: block * height,
      ),
      Paint()
        ..isAntiAlias = false
        ..color = color,
    );
  }

  // 갓생의 천사링, 재난의 뿔, 위기의 땀방울처럼 단계별 작은 장식을 그립니다.
  void _drawAccessories(
    Canvas canvas,
    double side,
    Offset center,
    double radius,
  ) {
    if (level == PressureLevel.godLife) {
      final haloPaint = Paint()
        ..isAntiAlias = false
        ..color = const Color(0xFFFFDA3B)
        ..style = PaintingStyle.stroke
        ..strokeWidth = side * 0.018;
      canvas.drawOval(
        Rect.fromCenter(
          center: _point(center, radius, -0.2, -1.13),
          width: radius * 0.62,
          height: radius * 0.16,
        ),
        haloPaint,
      );
    }

    if (level == PressureLevel.disaster) {
      final hornPaint = Paint()
        ..isAntiAlias = false
        ..color = const Color(0xFF242830)
        ..style = PaintingStyle.fill;
      canvas.drawPath(
        Path()
          ..moveTo(
            _point(center, radius, -0.72, -0.84).dx,
            _point(center, radius, -0.72, -0.84).dy,
          )
          ..lineTo(
            _point(center, radius, -0.92, -1.12).dx,
            _point(center, radius, -0.92, -1.12).dy,
          )
          ..lineTo(
            _point(center, radius, -0.52, -1.02).dx,
            _point(center, radius, -0.52, -1.02).dy,
          )
          ..close(),
        hornPaint,
      );
      canvas.drawPath(
        Path()
          ..moveTo(
            _point(center, radius, 0.72, -0.84).dx,
            _point(center, radius, 0.72, -0.84).dy,
          )
          ..lineTo(
            _point(center, radius, 0.92, -1.12).dx,
            _point(center, radius, 0.92, -1.12).dy,
          )
          ..lineTo(
            _point(center, radius, 0.52, -1.02).dx,
            _point(center, radius, 0.52, -1.02).dy,
          )
          ..close(),
        hornPaint,
      );
    }

    if (level == PressureLevel.crisis) {
      _pixel(
        canvas,
        center,
        radius,
        -0.82,
        -0.42,
        1.2,
        2.2,
        const Color(0xFF70D4FF),
      );
      _pixel(
        canvas,
        center,
        radius,
        0.82,
        -0.42,
        1.2,
        2.2,
        const Color(0xFF70D4FF),
      );
    }
  }

  // 큰 얼굴에서는 사진처럼 흰 하이라이트와 볼터치를 넣어 부드럽게 보이게 합니다.
  void _drawHighlights(
    Canvas canvas,
    double side,
    Offset center,
    double radius,
  ) {
    if (small) {
      return;
    }

    _pixel(
      canvas,
      center,
      radius,
      -0.48,
      -0.55,
      2.1,
      1.0,
      Colors.white.withValues(alpha: 0.78),
    );
    _pixel(
      canvas,
      center,
      radius,
      -0.62,
      -0.34,
      0.9,
      0.9,
      Colors.white.withValues(alpha: 0.78),
    );
    _pixel(
      canvas,
      center,
      radius,
      -0.42,
      -0.72,
      0.7,
      0.7,
      Colors.white.withValues(alpha: 0.78),
    );

    final blushPaint = Paint()
      ..isAntiAlias = false
      ..color = const Color(0xFFFF8EA4);
    canvas.drawOval(
      Rect.fromCenter(
        center: _point(center, radius, -0.48, 0.25),
        width: radius * 0.26,
        height: radius * 0.12,
      ),
      blushPaint,
    );
    canvas.drawOval(
      Rect.fromCenter(
        center: _point(center, radius, 0.48, 0.25),
        width: radius * 0.26,
        height: radius * 0.12,
      ),
      blushPaint,
    );
  }

  // 압박도 단계에 따라 눈과 입 모양을 다르게 그립니다.
  void _drawFaceParts(
    Canvas canvas,
    double side,
    Offset center,
    double radius,
  ) {
    const ink = Color(0xFF27251F);
    final linePaint = Paint()
      ..isAntiAlias = false
      ..color = ink
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.square
      ..strokeJoin = StrokeJoin.miter
      ..strokeWidth = side * (small ? 0.05 : 0.035);

    switch (level) {
      case PressureLevel.godLife:
      case PressureLevel.relaxed:
        _drawHappyEyes(canvas, center, radius, linePaint);
        _drawHappyMouth(canvas, center, radius, linePaint);
        break;
      case PressureLevel.caution:
        _drawStraightEyes(canvas, center, radius, linePaint);
        _drawStraightMouth(canvas, center, radius, linePaint);
        break;
      case PressureLevel.crisis:
        _drawWorriedEyes(canvas, center, radius, linePaint);
        _drawSadMouth(canvas, center, radius, linePaint);
        break;
      case PressureLevel.disaster:
        _drawXEyes(canvas, center, radius, linePaint);
        _drawSadMouth(canvas, center, radius, linePaint);
        break;
    }
  }

  // 웃는 눈은 세 개의 직선을 이어서 픽셀 아치처럼 보이게 합니다.
  void _drawHappyEyes(
    Canvas canvas,
    Offset center,
    double radius,
    Paint paint,
  ) {
    for (final x in [-0.42, 0.42]) {
      final path = Path()
        ..moveTo(
          _point(center, radius, x - 0.14, -0.12).dx,
          _point(center, radius, x - 0.14, -0.12).dy,
        )
        ..lineTo(
          _point(center, radius, x, -0.26).dx,
          _point(center, radius, x, -0.26).dy,
        )
        ..lineTo(
          _point(center, radius, x + 0.14, -0.12).dx,
          _point(center, radius, x + 0.14, -0.12).dy,
        );
      canvas.drawPath(path, paint);
    }
  }

  void _drawStraightEyes(
    Canvas canvas,
    Offset center,
    double radius,
    Paint paint,
  ) {
    for (final x in [-0.42, 0.42]) {
      canvas.drawLine(
        _point(center, radius, x - 0.1, -0.12),
        _point(center, radius, x + 0.1, -0.12),
        paint,
      );
    }
  }

  void _drawWorriedEyes(
    Canvas canvas,
    Offset center,
    double radius,
    Paint paint,
  ) {
    canvas.drawLine(
      _point(center, radius, -0.54, -0.24),
      _point(center, radius, -0.32, -0.08),
      paint,
    );
    canvas.drawLine(
      _point(center, radius, 0.54, -0.24),
      _point(center, radius, 0.32, -0.08),
      paint,
    );
  }

  void _drawXEyes(Canvas canvas, Offset center, double radius, Paint paint) {
    for (final x in [-0.42, 0.42]) {
      canvas.drawLine(
        _point(center, radius, x - 0.12, -0.24),
        _point(center, radius, x + 0.12, -0.02),
        paint,
      );
      canvas.drawLine(
        _point(center, radius, x + 0.12, -0.24),
        _point(center, radius, x - 0.12, -0.02),
        paint,
      );
    }
  }

  void _drawHappyMouth(
    Canvas canvas,
    Offset center,
    double radius,
    Paint paint,
  ) {
    final path = Path()
      ..moveTo(
        _point(center, radius, -0.34, 0.42).dx,
        _point(center, radius, -0.34, 0.42).dy,
      )
      ..lineTo(
        _point(center, radius, -0.18, 0.58).dx,
        _point(center, radius, -0.18, 0.58).dy,
      )
      ..lineTo(
        _point(center, radius, 0.18, 0.58).dx,
        _point(center, radius, 0.18, 0.58).dy,
      )
      ..lineTo(
        _point(center, radius, 0.34, 0.42).dx,
        _point(center, radius, 0.34, 0.42).dy,
      );
    canvas.drawPath(path, paint);
  }

  void _drawStraightMouth(
    Canvas canvas,
    Offset center,
    double radius,
    Paint paint,
  ) {
    canvas.drawLine(
      _point(center, radius, -0.22, 0.5),
      _point(center, radius, 0.22, 0.5),
      paint,
    );
  }

  void _drawSadMouth(Canvas canvas, Offset center, double radius, Paint paint) {
    final path = Path()
      ..moveTo(
        _point(center, radius, -0.34, 0.58).dx,
        _point(center, radius, -0.34, 0.58).dy,
      )
      ..lineTo(
        _point(center, radius, -0.18, 0.42).dx,
        _point(center, radius, -0.18, 0.42).dy,
      )
      ..lineTo(
        _point(center, radius, 0.18, 0.42).dx,
        _point(center, radius, 0.18, 0.42).dy,
      )
      ..lineTo(
        _point(center, radius, 0.34, 0.58).dx,
        _point(center, radius, 0.34, 0.58).dy,
      );
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant PixelFacePainter oldDelegate) {
    return oldDelegate.level != level || oldDelegate.small != small;
  }
}

// 홈 화면 하단의 다섯 단계 상태 막대입니다.
// PressureLevel.values 순서를 그대로 사용해서 갓생, 여유, 주의, 위기, 재난 순서로 보입니다.
class LevelRail extends StatelessWidget {
  const LevelRail({super.key, required this.activeLevel, this.compact = false});

  final PressureLevel activeLevel;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: PressureLevel.values.map((level) {
        final active = level == activeLevel;
        return Expanded(
          child: Column(
            children: [
              SizedBox(
                height: compact ? 56 : 66,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // 현재 선택된 단계에는 네모 테두리를 표시합니다.
                    if (active)
                      Container(
                        width: compact ? 50 : 58,
                        height: compact ? 50 : 58,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: level.textColor, width: 3),
                        ),
                      ),
                    SizedBox.square(
                      dimension: compact ? 40 : 48,
                      child: PixelFace(level: level, small: true),
                    ),
                  ],
                ),
              ),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  level.label,
                  maxLines: 1,
                  style: TextStyle(
                    color: level.textColor,
                    fontWeight: FontWeight.w900,
                    fontSize: compact ? 12 : 14,
                  ),
                ),
              ),
              SizedBox(
                height: compact ? 10 : 14,
                child: active
                    ? Icon(
                        Icons.arrow_drop_up,
                        color: level.textColor,
                        size: compact ? 22 : 26,
                      )
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
