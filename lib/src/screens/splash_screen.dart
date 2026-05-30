import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:villabook/src/screens/welcome_screen.dart';
import 'package:villabook/src/theme/app_theme.dart';
import 'package:villabook/utils/app_colors.dart';
import 'package:villabook/utils/dimensions.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool _inicioAnimacion = false;

  @override
  void initState() {
    super.initState();
    _navigateToWelcome();
    _startAnimation();
  }

  _navigateToWelcome() async {
    await Future.delayed(const Duration(seconds: 7));
    Navigator.pushReplacement(
        // ignore: use_build_context_synchronously
        context,
        MaterialPageRoute(builder: (context) => const WelcomeScreen()));
  }

  _startAnimation() {
    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        _inicioAnimacion = true;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(statusBarColor: Colors.transparent));
    return MaterialApp(
      title: 'Material App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: Scaffold(body: LayoutBuilder(builder: (context, constraints) {
        double screenHeight = constraints.maxHeight;
        double logoHeight = 240;
        double finalPosition = (screenHeight - logoHeight) / 2;
        return Stack(
          fit: StackFit.expand,
          children: [
            AnimatedPositioned(
              duration: const Duration(seconds: 3),
              curve: Curves.easeInOut,
              bottom: _inicioAnimacion ? finalPosition : -logoHeight,
              left: 0,
              right: 0,
              child: AnimatedOpacity(
                  opacity: _inicioAnimacion ? 1 : 0,
                  duration: const Duration(seconds: 4),
                  child: Center(
                    child: Image.asset(
                      'assets/images/logoapp.png',
                      height: logoHeight,
                    ),
                  )),
            ),
            Positioned(
                bottom: Dimensions.mediumPadding,
                left: 0,
                right: 0,
                child: Padding(
                  padding:
                      const EdgeInsets.only(bottom: Dimensions.mediumPadding),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        'BiblioTech',
                        style: Theme.of(context).textTheme.displayLarge?.copyWith(
                              color: const Color(0xFF003366), // Azul oscuro
                            ),
                      ),
                      TextButton(
                        onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const WelcomeScreen())),
                        style: TextButton.styleFrom(
                          side: const BorderSide(
                              color: AppColors.primaryVariant, width: 2),
                        ),
                        child: const Text("Bienvenido"),
                      )
                    ],
                  ),
                ))
          ],
        );
      })),
    );
  }
}