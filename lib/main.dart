// lib/main.dart - Complete Hacker Theme Splash Screen (Fixed)
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HackerApp',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        fontFamily: GoogleFonts.orbitron().fontFamily,
      ),
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
    );
  }
}

// ==================== SPLASH SCREEN ====================
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _glowAnimation;

  String _hackerText = '';
  int _textIndex = 0;
  final String _fullText = '> INITIALIZING SYSTEM...\n> LOADING MODULES...\n> CONNECTING TO SERVER...\n> ACCESS GRANTED...';
  final List<String> _matrixChars = ['0', '1', ' ', '@', '#', '\$', '%', '&', '*', '+', '='];

  @override
  void initState() {
    super.initState();

    // Animations
    _controller = AnimationController(
      duration: const Duration(seconds: 5),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
    );

    _glowAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _controller.forward();

    // Hacker text typing effect
    _startTypingEffect();

    // Matrix rain effect
    _startMatrixEffect();

    // Navigate after 5 seconds
    Timer(const Duration(seconds: 5), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const HomePage()),
        );
      }
    });
  }

  void _startTypingEffect() {
    Timer.periodic(const Duration(milliseconds: 80), (timer) {
      if (_textIndex < _fullText.length) {
        setState(() {
          _hackerText += _fullText[_textIndex];
          _textIndex++;
        });
      } else {
        timer.cancel();
      }
    });
  }

  void _startMatrixEffect() {
    Timer.periodic(const Duration(milliseconds: 100), (timer) {
      if (mounted) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.center,
            colors: [
              const Color(0xFF0A0E1A),
              const Color(0xFF000000),
            ],
            radius: 1.5,
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              // Matrix Rain Effect Background
              ...List.generate(30, (index) {
                return Positioned(
                  left: (index * 15.0) % MediaQuery.of(context).size.width,
                  top: (DateTime.now().millisecondsSinceEpoch / 100 * (index + 1)) %
                      MediaQuery.of(context).size.height - 50,
                  child: Opacity(
                    opacity: 0.1 + (index % 5) * 0.05,
                    child: Text(
                      _matrixChars[index % _matrixChars.length],
                      style: TextStyle(
                        color: Colors.green.shade400,
                        fontSize: 12 + (index % 8),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              }),

              // Main Content
              Center(
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: ScaleTransition(
                    scale: _scaleAnimation,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Glowing Terminal Icon
                        AnimatedBuilder(
                          animation: _glowAnimation,
                          builder: (context, child) {
                            return Container(
                              padding: const EdgeInsets.all(30),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.green.shade400.withOpacity(_glowAnimation.value * 0.8),
                                  width: 3,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.green.shade400.withOpacity(_glowAnimation.value * 0.5),
                                    spreadRadius: 20,
                                    blurRadius: 60,
                                  ),
                                ],
                              ),
                              child: Icon(
                                Icons.terminal,
                                size: 70,
                                color: Colors.green.shade400,
                              ),
                            );
                          },
                        ),

                        const SizedBox(height: 30),

                        // Hacker Title
                        ShaderMask(
                          shaderCallback: (bounds) => LinearGradient(
                            colors: [
                              Colors.green.shade300,
                              Colors.green.shade700,
                              Colors.green.shade300,
                            ],
                            stops: const [0.0, 0.5, 1.0],
                          ).createShader(bounds),
                          child: Text(
                            'HACKER MODE',
                            style: GoogleFonts.orbitron(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 6,
                              color: Colors.white,
                            ),
                          ),
                        ),

                        const SizedBox(height: 10),

                        // Subtitle with typing effect
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                          decoration: BoxDecoration(
                            color: Colors.green.shade900.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: Colors.green.shade400.withOpacity(0.3),
                              width: 1,
                            ),
                          ),
                          child: Text(
                            '> SYSTEM SECURE',
                            style: GoogleFonts.orbitron(
                              fontSize: 12,
                              color: Colors.green.shade400,
                              letterSpacing: 4,
                            ),
                          ),
                        ),

                        const SizedBox(height: 40),

                        // Hacker Terminal Text
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.8),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: Colors.green.shade400.withOpacity(0.2),
                              width: 1,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    width: 12,
                                    height: 12,
                                    decoration: const BoxDecoration(
                                      color: Colors.red,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Container(
                                    width: 12,
                                    height: 12,
                                    decoration: const BoxDecoration(
                                      color: Colors.orange,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Container(
                                    width: 12,
                                    height: 12,
                                    decoration: const BoxDecoration(
                                      color: Colors.green,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const Spacer(),
                                  Text(
                                    'TERMINAL',
                                    style: GoogleFonts.orbitron(
                                      fontSize: 8,
                                      color: Colors.grey.shade500,
                                      letterSpacing: 2,
                                    ),
                                  ),
                                ],
                              ),
                              const Divider(color: Colors.green, height: 20),
                              SizedBox(
                                height: 120,
                                child: SingleChildScrollView(
                                  child: Text(
                                    _hackerText,
                                    style: GoogleFonts.orbitron(
                                      fontSize: 11,
                                      color: Colors.green.shade400,
                                      height: 1.8,
                                      letterSpacing: 1,
                                    ),
                                  ),
                                ),
                              ),
                              if (_textIndex < _fullText.length)
                                Container(
                                  width: 8,
                                  height: 16,
                                  color: Colors.green.shade400,
                                  child: AnimatedBuilder(
                                    animation: _glowAnimation,
                                    builder: (context, child) {
                                      return Container(
                                        color: Colors.green.shade400.withOpacity(_glowAnimation.value),
                                      );
                                    },
                                  ),
                                ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 30),

                        // Loading Bar
                        Container(
                          width: 200,
                          height: 4,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade900,
                            borderRadius: BorderRadius.circular(2),
                          ),
                          child: AnimatedBuilder(
                            animation: _controller,
                            builder: (context, child) {
                              return FractionallySizedBox(
                                widthFactor: _controller.value,
                                child: Container(
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        Colors.green.shade400,
                                        Colors.green.shade700,
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(2),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.green.shade400.withOpacity(0.5),
                                        spreadRadius: 2,
                                        blurRadius: 10,
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),

                        const SizedBox(height: 10),

                        // Percentage
                        AnimatedBuilder(
                          animation: _controller,
                          builder: (context, child) {
                            return Text(
                              '${(_controller.value * 100).toInt()}%',
                              style: GoogleFonts.orbitron(
                                fontSize: 14,
                                color: Colors.green.shade400,
                                letterSpacing: 2,
                              ),
                            );
                          },
                        ),

                        const SizedBox(height: 30),

                        // Loading Spinner
                        const SpinKitFadingCircle(
                          color: Colors.green,
                          size: 40,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==================== HOME PAGE ====================
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(
          'HACKER MODE',
          style: GoogleFonts.orbitron(
            color: Colors.green.shade400,
            letterSpacing: 2,
          ),
        ),
        backgroundColor: Colors.black,
        elevation: 0,
        leading: Icon(
          Icons.terminal,
          color: Colors.green.shade400,
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFF0A0E1A),
              Colors.black,
            ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(40),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.green.shade400.withOpacity(0.3),
                    width: 2,
                  ),
                ),
                child: Icon(
                  Icons.check_circle,
                  size: 80,
                  color: Colors.green.shade400,
                ),
              ),
              const SizedBox(height: 30),
              Text(
                'ACCESS GRANTED',
                style: GoogleFonts.orbitron(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.green.shade400,
                  letterSpacing: 4,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'SYSTEM SECURE',
                style: GoogleFonts.orbitron(
                  fontSize: 14,
                  color: Colors.green.shade600,
                  letterSpacing: 2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}