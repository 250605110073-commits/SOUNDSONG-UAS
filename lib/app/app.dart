
import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'auth_gate.dart';
import 'theme_controller.dart';

class ItunesSoundSongApp extends StatefulWidget {
  const ItunesSoundSongApp({super.key});

  @override
  State<ItunesSoundSongApp> createState() =>
      _ItunesSoundSongAppState();
}

class _ItunesSoundSongAppState
    extends State<ItunesSoundSongApp> {
  final ThemeController _themeController =
      ThemeController.instance;

  @override
  void initState() {
    super.initState();
    _themeController.loadTheme();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _themeController,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'SOUNDSONG',
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: _themeController.themeMode,
          home: const AnimatedSplashScreen(),
        );
      },
    );
  }
}

class AnimatedSplashScreen extends StatefulWidget {
  const AnimatedSplashScreen({super.key});

  @override
  State<AnimatedSplashScreen> createState() =>
      _AnimatedSplashScreenState();
}

class _AnimatedSplashScreenState
    extends State<AnimatedSplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoController;
  late AnimationController _equalizerController;

  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _logoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );

    _equalizerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _logoController,
      curve: Curves.easeIn,
    );

    _scaleAnimation = Tween<double>(
      begin: 0.55,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _logoController,
        curve: Curves.elasticOut,
      ),
    );

    _logoController.forward();
    _equalizerController.repeat();

    Timer(const Duration(milliseconds: 3200), () {
      if (!mounted) return;

      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) =>
              AuthGate(),
          transitionsBuilder:
              (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation,
              child: child,
            );
          },
          transitionDuration:
              const Duration(milliseconds: 700),
        ),
      );
    });
  }

  @override
  void dispose() {
    _logoController.dispose();
    _equalizerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const lime = Color(0xFFC6F432);

    return Scaffold(
      backgroundColor: const Color(0xFF10110F),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FadeTransition(
              opacity: _fadeAnimation,
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: AnimatedBuilder(
                  animation: _equalizerController,
                  builder: (context, child) {
                    final glow = 12 +
                        (math.sin(
                              _equalizerController.value *
                                  math.pi *
                                  2,
                            ) *
                            8);

                    return Container(
                      width: 190,
                      height: 190,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(42),
                        boxShadow: [
                          BoxShadow(
                            color: lime.withValues(alpha: 0.16),
                            blurRadius: glow * 2,
                            spreadRadius: 3,
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(42),
                        child: Image.asset(
                          'assets/icon/soundsong_icon.png',
                          fit: BoxFit.cover,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            const SizedBox(height: 32),

            FadeTransition(
              opacity: _fadeAnimation,
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'SOUND',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 3,
                    ),
                  ),
                  Text(
                    'SONG',
                    style: TextStyle(
                      color: lime,
                      fontSize: 30,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 3,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            AnimatedBuilder(
              animation: _equalizerController,
              builder: (context, child) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(7, (index) {
                    final wave = math.sin(
                      (_equalizerController.value *
                              math.pi *
                              2) +
                          (index * 0.8),
                    );

                    final height = 12 + ((wave + 1) * 19);

                    return Container(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 3,
                      ),
                      width: 5,
                      height: height,
                      decoration: BoxDecoration(
                        color: lime,
                        borderRadius: BorderRadius.circular(8),
                      ),
                    );
                  }),
                );
              },
            ),

            const SizedBox(height: 22),

            FadeTransition(
              opacity: _fadeAnimation,
              child: Text(
                'FEEL THE MUSIC',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.55),
                  fontSize: 11,
                  letterSpacing: 4,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
