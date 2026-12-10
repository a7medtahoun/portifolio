import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import '../home/home_screen.dart';
import 'splash_config.dart';
import 'widgets/splash_background.dart';
import 'widgets/splash_progress_bar.dart';
import 'widgets/splash_text_block.dart';
import 'widgets/splash_vignette.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _intro;
  late final AnimationController _loop;
  Timer? _timer;
  Offset _target = Offset.zero;
  Offset _current = Offset.zero;
  bool _navigated = false;

  @override
  void initState() {
    super.initState();
    _intro = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: SplashConfig.introMs),
    )..forward();
    _loop = AnimationController(vsync: this, duration: const Duration(seconds: 12))
      ..addListener(() => _current = Offset.lerp(_current, _target, 0.06)!)
      ..repeat();
    _timer = Timer(SplashConfig.duration, _goHome);
  }

  void _onHover(PointerHoverEvent e) {
    final size = MediaQuery.sizeOf(context);
    _target = Offset(
      (e.localPosition.dx / size.width - 0.5) * 2,
      (e.localPosition.dy / size.height - 0.5) * 2,
    );
  }

  void _goHome() {
    if (_navigated || !mounted) return;
    _navigated = true;
    Navigator.of(context).pushReplacement(PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 1000),
      pageBuilder: (_, __, ___) => const HomeScreen(),
      transitionsBuilder: (_, anim, __, child) =>
          FadeTransition(opacity: anim, child: child),
    ));
  }

  @override
  void dispose() {
    _timer?.cancel();
    _intro.dispose();
    _loop.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _goHome, // اضغط للتخطي
        child: MouseRegion(
          onHover: _onHover,
          child: Stack(
            fit: StackFit.expand,
            children: [
              // الجزء المتحرك بس هو اللي بيتعاد بناؤه كل فريم
              AnimatedBuilder(
                animation: Listenable.merge([_intro, _loop]),
                builder: (_, __) {
                  final a = _loop.value * 2 * math.pi;
                  final tilt = _current +
                      Offset(math.sin(a) * 0.25, math.cos(a) * 0.15);
                  return SplashBackground(
                    intro: Curves.easeOutCubic.transform(_intro.value),
                    t: _loop.value,
                    tilt: tilt,
                  );
                },
              ),
              const SplashVignette(),
              const SplashTextBlock(),
              const SplashProgressBar(),
            ],
          ),
        ),
      ),
    );
  }
}