import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Infinity Castle')),
        body: const MoveImage(),
      ),
    );
  }
}

class MoveImage extends StatefulWidget {
  const MoveImage({super.key});

  @override
  State<MoveImage> createState() => _MoveImageState();
}

class _MoveImageState extends State<MoveImage>
    with SingleTickerProviderStateMixin {
  late Ticker _ticker;
  bool topLeft = true;

  double top = 50;
  double left = 50;

  double startTop = 50;
  double startLeft = 50;
  double endTop = 50;
  double endLeft = 50;

  Duration duration = const Duration(seconds: 1);
  late DateTime startTime;

  @override
  void initState() {
    super.initState();
    _ticker = createTicker(_onTick);
  }

  void _onTick(Duration elapsed) {
    final t = (DateTime.now().difference(startTime).inMilliseconds /
            duration.inMilliseconds)
        .clamp(0.0, 1.0);

    setState(() {
      top = startTop + (endTop - startTop) * t;
      left = startLeft + (endLeft - startLeft) * t;
    });

    if (t >= 1.0) _ticker.stop();
  }

  void _move() {
    startTop = top;
    startLeft = left;

    if (topLeft) {
      endTop = 300;
      endLeft = 300;
    } else {
      endTop = 50;
      endLeft = 50;
    }

    topLeft = !topLeft;
    startTime = DateTime.now();
    _ticker.start();
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Image.asset(
            'images/infinitycastle.jpg', // BG
            fit: BoxFit.cover,
          ),
        ),

        // move image
        Positioned(
          top: top,
          left: left,
          child: GestureDetector(
            onTap: _move,
            child: Image.asset(
              'images/zZz.png', // your moving image
              width: 100,
              height: 100,
              fit: BoxFit.cover,
            ),
          ),
        ),
      ],
    );
  }
}
