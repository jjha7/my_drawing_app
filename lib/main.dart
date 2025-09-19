import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const EmojiApp());
}

class EmojiApp extends StatelessWidget {
  const EmojiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Emoji Drawing App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const EmojiHome(),
    );
  }
}

class EmojiHome extends StatefulWidget {
  const EmojiHome({super.key});

  @override
  State<EmojiHome> createState() => _EmojiHomeState();
}

class _EmojiHomeState extends State<EmojiHome> {
  String _selectedEmoji = "Smiley";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Emoji Drawing App")),
      body: Column(
        children: [
          const SizedBox(height: 20),
          DropdownButton<String>(
            value: _selectedEmoji,
            items: const [
              DropdownMenuItem(value: "Smiley", child: Text("Smiley Face 😃")),
              DropdownMenuItem(value: "Heart", child: Text("Heart ❤️")),
              DropdownMenuItem(value: "Party", child: Text("Party Face 🎉")),
            ],
            onChanged: (value) {
              setState(() {
                _selectedEmoji = value!;
              });
            },
          ),
          const SizedBox(height: 20),
          Expanded(
            child: Center(
              child: CustomPaint(
                size: const Size(300, 300),
                painter: EmojiPainter(_selectedEmoji),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class EmojiPainter extends CustomPainter {
  final String emojiType;
  EmojiPainter(this.emojiType);

  @override
  void paint(Canvas canvas, Size size) {
    switch (emojiType) {
      case "Smiley":
        _drawSmiley(canvas, size);
        break;
      case "Heart":
        _drawHeart(canvas, size);
        break;
      case "Party":
        _drawPartyFace(canvas, size);
        break;
    }
  }

  void _drawSmiley(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.yellow;

    // Face
    canvas.drawCircle(Offset(size.width / 2, size.height / 2), 100, paint);

    // Eyes
    paint.color = Colors.black;
    canvas.drawCircle(
        Offset(size.width / 2 - 40, size.height / 2 - 30), 10, paint);
    canvas.drawCircle(
        Offset(size.width / 2 + 40, size.height / 2 - 30), 10, paint);

    // Smile
    final smileRect = Rect.fromCircle(
        center: Offset(size.width / 2, size.height / 2 + 10), radius: 70);
    final smilePaint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5;
    canvas.drawArc(smileRect, 0, pi, false, smilePaint);
  }

  void _drawHeart(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.red;

    final path = Path();
    path.moveTo(size.width / 2, size.height / 2 + 40);
    path.cubicTo(size.width / 2 + 80, size.height / 2 - 40,
        size.width / 2 + 40, size.height / 2 - 120, size.width / 2,
        size.height / 2 - 40);
    path.cubicTo(size.width / 2 - 40, size.height / 2 - 120,
        size.width / 2 - 80, size.height / 2 - 40, size.width / 2,
        size.height / 2 + 40);

    canvas.drawPath(path, paint);
  }

  void _drawPartyFace(Canvas canvas, Size size) {
    final facePaint = Paint()..color = Colors.yellow;
    final blackPaint = Paint()..color = Colors.black;
    final hatPaint = Paint()..color = Colors.blue;
    final confettiPaint = Paint()..color = Colors.purple;

    // Face
    canvas.drawCircle(Offset(size.width / 2, size.height / 2), 100, facePaint);

    // Eyes
    canvas.drawCircle(
        Offset(size.width / 2 - 35, size.height / 2 - 20), 10, blackPaint);
    canvas.drawCircle(
        Offset(size.width / 2 + 35, size.height / 2 - 20), 10, blackPaint);

    // Smile
    final smileRect = Rect.fromCircle(
        center: Offset(size.width / 2, size.height / 2 + 20), radius: 60);
    final smilePaint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5;
    canvas.drawArc(smileRect, 0, pi, false, smilePaint);

    // Party Hat
    final hatPath = Path();
    hatPath.moveTo(size.width / 2, size.height / 2 - 120);
    hatPath.lineTo(size.width / 2 - 60, size.height / 2 - 20);
    hatPath.lineTo(size.width / 2 + 60, size.height / 2 - 20);
    hatPath.close();
    canvas.drawPath(hatPath, hatPaint);

    // Confetti
    for (int i = 0; i < 10; i++) {
      final dx = (size.width / 2 - 80) + i * 15;
      final dy = size.height / 2 + 100 + (i % 2) * 10;
      canvas.drawCircle(Offset(dx, dy), 5, confettiPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
