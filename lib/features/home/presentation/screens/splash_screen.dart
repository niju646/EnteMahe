import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mahe/core/routes/router_constants.dart';

// ── Palette (mirrors HomeScreen) ──────────────────────────────────────────────
class _C {
  static const bg = Color(0xFFF5F2EE);
  static const ink = Color(0xFF1C1917);
  static const inkMuted = Color(0xFF78716C);
  static const accent = Color(0xFFD97706);
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  // Logo
  late AnimationController _logoCtrl;
  late Animation<double> _logoScale;
  late Animation<double> _logoOpacity;

  // Accent ring
  late AnimationController _ringCtrl;
  late Animation<double> _ringScale;
  late Animation<double> _ringOpacity;

  // Text
  late AnimationController _textCtrl;
  late Animation<double> _textOpacity;
  late Animation<Offset> _textSlide;

  // Tagline
  late AnimationController _tagCtrl;
  late Animation<double> _tagOpacity;

  // Progress bar
  late AnimationController _progressCtrl;

  // Dots
  late AnimationController _dotsCtrl;

  @override
  void initState() {
    super.initState();
    _setup();
    _run();
  }

  void _setup() {
    _logoCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _logoScale = _logoCtrl.drive(
      Tween(begin: 0.5, end: 1.0).chain(CurveTween(curve: Curves.elasticOut)),
    );
    _logoOpacity = _logoCtrl.drive(
      Tween(begin: 0.0, end: 1.0).chain(CurveTween(curve: Curves.easeIn)),
    );

    _ringCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _ringScale = _ringCtrl.drive(
      Tween(begin: 0.6, end: 1.0).chain(CurveTween(curve: Curves.easeOut)),
    );
    _ringOpacity = _ringCtrl.drive(
      Tween(begin: 0.0, end: 1.0).chain(CurveTween(curve: Curves.easeIn)),
    );

    _textCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _textOpacity = _textCtrl.drive(
      Tween(begin: 0.0, end: 1.0).chain(CurveTween(curve: Curves.easeIn)),
    );
    _textSlide = _textCtrl.drive(
      Tween(
        begin: const Offset(0, 0.5),
        end: Offset.zero,
      ).chain(CurveTween(curve: Curves.easeOut)),
    );

    _tagCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _tagOpacity = _tagCtrl.drive(
      Tween(begin: 0.0, end: 1.0).chain(CurveTween(curve: Curves.easeIn)),
    );

    _progressCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    );

    _dotsCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat();
  }

  Future<void> _run() async {
    await Future.delayed(const Duration(milliseconds: 200));
    _ringCtrl.forward();
    await Future.delayed(const Duration(milliseconds: 100));
    _logoCtrl.forward();
    await Future.delayed(const Duration(milliseconds: 500));
    _textCtrl.forward();
    await Future.delayed(const Duration(milliseconds: 200));
    _tagCtrl.forward();
    await Future.delayed(const Duration(milliseconds: 200));
    _progressCtrl.forward();
    await Future.delayed(const Duration(milliseconds: 1800));
    if (mounted) context.goNamed(RouteConstants.bottomNavScreen, extra: 0);
  }

  @override
  void dispose() {
    _logoCtrl.dispose();
    _ringCtrl.dispose();
    _textCtrl.dispose();
    _tagCtrl.dispose();
    _progressCtrl.dispose();
    _dotsCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _C.bg,
      body: Stack(
        children: [
          Positioned.fill(child: CustomPaint(painter: _GridPainter())),

          // ── Center content ─────────────────────────────────────────────
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Ring + Logo stack
                AnimatedBuilder(
                  animation: Listenable.merge([_ringCtrl, _logoCtrl]),
                  builder: (_, _) {
                    return Stack(
                      alignment: Alignment.center,
                      children: [
                        // Outer amber ring
                        Opacity(
                          opacity: _ringOpacity.value,
                          child: Transform.scale(
                            scale: _ringScale.value,
                            child: Container(
                              width: 128,
                              height: 128,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: _C.accent.withAlpha(25),
                                  width: 1.5,
                                ),
                              ),
                            ),
                          ),
                        ),

                        // Logo card
                        Opacity(
                          opacity: _logoOpacity.value,
                          child: Transform.scale(
                            scale: _logoScale.value,
                            child: Container(
                              width: 90,
                              height: 90,
                              decoration: BoxDecoration(
                                color: _C.bg,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: _C.accent.withAlpha(15),
                                    blurRadius: 30,
                                    offset: const Offset(0, 10),
                                  ),
                                  BoxShadow(
                                    color: Colors.black.withAlpha(6),
                                    blurRadius: 10,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              padding: const EdgeInsets.all(20),
                              child: Image.asset(
                                'assets/logo.png',
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),

                const SizedBox(height: 32),

                // App name
                SlideTransition(
                  position: _textSlide,
                  child: FadeTransition(
                    opacity: _textOpacity,
                    child: const Text(
                      'Ente Mahe',
                      style: TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.w800,
                        color: _C.ink,
                        letterSpacing: -1.5,
                        height: 1,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                // Tagline with accent underline
                FadeTransition(
                  opacity: _tagOpacity,
                  child: Column(
                    children: [
                      Text(
                        'Discover · Connect · Explore',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: _C.inkMuted,
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        width: 36,
                        height: 3,
                        decoration: BoxDecoration(
                          color: _C.accent,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Subtle editorial grid ──────────────────────────────────────────────────────
class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFD97706).withAlpha(4)
      ..strokeWidth = 1;

    const step = 48.0;
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(_) => false;
}
