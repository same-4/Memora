import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:memora/screens/auth/login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;
  late Animation<double> _btnFade;
  int _activeDot = 0;
  Timer? _dotTimer;

  @override
  void initState() {
    super.initState();

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
    );

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _fadeAnim = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.7, curve: Curves.easeOut),
    );

    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.12),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.8, curve: Curves.easeOut),
      ),
    );

    _btnFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.5, 1.0, curve: Curves.easeIn),
    );

    Future.delayed(const Duration(milliseconds: 300), () {
      _controller.forward();
    });

    _dotTimer = Timer.periodic(const Duration(milliseconds: 600), (t) {
      if (mounted) {
        setState(() {
          _activeDot = (_activeDot + 1) % 3;
        });
      }
    });

    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          PageRouteBuilder(
            transitionDuration: const Duration(milliseconds: 500),
            pageBuilder: (_, __, ___) => const LoginScreen(),
            transitionsBuilder: (_, anim, __, child) =>
                FadeTransition(opacity: anim, child: child),
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _dotTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF5B7B5E),
      body: SafeArea(
        child: Column(
          children: [

            /// Main content — centered
            Expanded(
              child: FadeTransition(
                opacity: _fadeAnim,
                child: SlideTransition(
                  position: _slideAnim,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [

                      /// Icon container
                      Container(
                        width: 88,
                        height: 88,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(26),
                        ),
                        child: const Center(
                          child: _MemoraIcon(size: 46),
                        ),
                      ),

                      const SizedBox(height: 30),

                      /// App name
                      const Text(
                        "Memora",
                        style: TextStyle(
                          fontFamily: 'Georgia',
                          fontSize: 40,
                          fontWeight: FontWeight.w400,
                          color: Colors.white,
                          letterSpacing: -0.5,
                          height: 1,
                        ),
                      ),

                      const SizedBox(height: 10),

                      /// Tagline
                      Text(
                        "Every memory has a place",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w300,
                          color: Colors.white.withOpacity(0.65),
                          letterSpacing: 0.3,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            /// Bottom — dots + button
            FadeTransition(
              opacity: _btnFade,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 52),
                child: Column(
                  children: [

                    /// Dots
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(3, (i) {
                        final isActive = i == _activeDot;
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: isActive ? 20 : 6,
                          height: 6,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(
                              isActive ? 1.0 : 0.35,
                            ),
                            borderRadius: BorderRadius.circular(3),
                          ),
                        );
                      }),
                    ),

                    const SizedBox(height: 24),

                    /// Get Started button
                    SizedBox(
                      width: 180,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            PageRouteBuilder(
                              transitionDuration:
                                  const Duration(milliseconds: 500),
                              pageBuilder: (_, __, ___) =>
                                  const LoginScreen(),
                              transitionsBuilder:
                                  (_, anim, __, child) =>
                                      FadeTransition(
                                opacity: anim,
                                child: child,
                              ),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: const Color(0xFF5B7B5E),
                          elevation: 0,
                          shape: const StadiumBorder(),
                          textStyle: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            letterSpacing: 0.3,
                          ),
                        ),
                        child: const Text("Get Started"),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Custom icon — film strip / memory frames
class _MemoraIcon extends StatelessWidget {
  final double size;
  const _MemoraIcon({required this.size});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: _MemoryIconPainter(),
    );
  }
}

class _MemoryIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final fillPaint = Paint()
      ..color = Colors.white.withOpacity(0.85)
      ..style = PaintingStyle.fill;

    final double w = size.width;
    final double h = size.height;

    // Outer rounded rectangle — main frame
    final RRect outerFrame = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.05, h * 0.12, w * 0.9, h * 0.76),
      const Radius.circular(6),
    );
    canvas.drawRRect(outerFrame, paint);

    // Left film holes — 2 small squares
    final holePaint = Paint()
      ..color = Colors.white.withOpacity(0.85)
      ..style = PaintingStyle.fill;

    final double holeW = w * 0.1;
    final double holeH = h * 0.1;
    final double holeX = w * 0.08;

    for (final dy in [h * 0.28, h * 0.62]) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(holeX, dy, holeW, holeH),
          const Radius.circular(2),
        ),
        holePaint,
      );
    }

    // Right film holes — 2 small squares
    final double holeX2 = w * 0.82;
    for (final dy in [h * 0.28, h * 0.62]) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(holeX2, dy, holeW, holeH),
          const Radius.circular(2),
        ),
        holePaint,
      );
    }

    // Inner image area — soft filled rect
    final RRect inner = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.24, h * 0.22, w * 0.52, h * 0.38),
      const Radius.circular(4),
    );
    canvas.drawRRect(inner, Paint()..color = Colors.white.withOpacity(0.2)..style = PaintingStyle.fill);
    canvas.drawRRect(inner, paint..strokeWidth = 1.6);

    // Mountain shape inside inner frame — memory scene
    final path = Path();
    path.moveTo(w * 0.26, h * 0.58);
    path.lineTo(w * 0.36, h * 0.40);
    path.lineTo(w * 0.46, h * 0.52);
    path.lineTo(w * 0.55, h * 0.34);
    path.lineTo(w * 0.74, h * 0.58);
    path.close();

    canvas.drawPath(
      path,
      Paint()
        ..color = Colors.white.withOpacity(0.55)
        ..style = PaintingStyle.fill,
    );

    // Sun dot
    canvas.drawCircle(
      Offset(w * 0.67, h * 0.30),
      w * 0.04,
      fillPaint..color = Colors.white.withOpacity(0.9),
    );

    // Bottom label lines — 2 short horizontal strokes
    final linePaint = Paint()
      ..color = Colors.white.withOpacity(0.5)
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
      Offset(w * 0.30, h * 0.72),
      Offset(w * 0.55, h * 0.72),
      linePaint,
    );
    canvas.drawLine(
      Offset(w * 0.35, h * 0.80),
      Offset(w * 0.65, h * 0.80),
      linePaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}