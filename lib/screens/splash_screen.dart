import 'package:flutter/material.dart';
import 'main_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // 1. صورة الخلفية
          Image.asset(
            'assets/images/welcome_bg.jpg',
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Image.network(
                'https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=1000&q=80',
                fit: BoxFit.cover,
              );
            },
          ),

          // 2. طبقة تدرج خفيفة لتحسين وضوح النص والزر
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.white.withOpacity(0.15),
                  Colors.transparent,
                  Colors.black.withOpacity(0.25),
                ],
              ),
            ),
          ),

          // 3. محتوى الشاشة
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28.0, vertical: 32.0),
              child: Column(
                children: [
                  const SizedBox(height: 65),

                  // عبارة Travel More مع الميلان والخط المنحني تحتها
                  Transform.rotate(
                    angle: -0.09,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          'Travel\nMore',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 54,
                            height: 1.05,
                            fontWeight: FontWeight.w600,
                            fontStyle: FontStyle.italic,
                            fontFamily: 'cursive',
                            color: Color(0xFF284639),
                          ),
                        ),
                        const SizedBox(height: 6),
                        CustomPaint(
                          size: const Size(165, 14),
                          painter: _UnderlineBrushPainter(
                            color: const Color(0xFF6B8376).withOpacity(0.75),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Spacer(),

                  // زر Get Started السفلي المرتبط بـ MainScreen
                  SizedBox(
                    width: 225,
                    height: 54,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const MainScreen(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF33473D).withOpacity(0.92),
                        foregroundColor: Colors.white,
                        elevation: 4,
                        shadowColor: Colors.black38,
                        shape: const StadiumBorder(),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Get Started',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 0.3,
                            ),
                          ),
                          SizedBox(width: 10),
                          Icon(Icons.arrow_forward, size: 19),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _UnderlineBrushPainter extends CustomPainter {
  final Color color;
  _UnderlineBrushPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.2
      ..strokeCap = StrokeCap.round;

    final path = Path()
      ..moveTo(0, size.height * 0.85)
      ..quadraticBezierTo(
        size.width * 0.45,
        size.height * 0.1,
        size.width,
        size.height * 0.25,
      );

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}