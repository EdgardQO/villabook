import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:villabook/src/components/heading_image.dart';
import 'package:villabook/src/screens/home_screen.dart';
import 'package:villabook/src/screens/terms_screen.dart';
import 'package:villabook/src/theme/app_theme.dart';
import 'package:villabook/utils/dimensions.dart';

void main() => runApp(const StartScreen());

class StartScreen extends StatelessWidget {
  const StartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    //sesion2
    SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(statusBarColor: Colors.transparent));
    //sesion2
    return MaterialApp(
      title: 'Material App',
      theme: AppTheme.lightTheme,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Volver'),
          leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.pop(context),
            ),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween, //segundaSesion
            children: [
              const HeadingImage(
                  imagePath: 'assets/images/banner.jpg', title: 'BiblioTech'),//segundaSesion
              Text(
                '¡Bienvenido!', //segundaSesion
                style: Theme.of(context).textTheme.displayLarge,
              ), //SegundaSesion

              const Padding(
                padding: EdgeInsets.all(Dimensions.largePadding),
                child: Text(
                  "BiblioTech es tu entrada al conocimiento digital. Descubre la amplia colección de libros y recursos tecnológicos.¡Explora, descubre y sumérgete en la innovación!",
                  textAlign: TextAlign.center,
                ),
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  OutlinedButton(
                      onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const TermsScreen())),
                      child: const Text("Términos")),
                  const SizedBox(
                    width: Dimensions.smallPadding,
                  ),
                  OutlinedButton(
                      onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const HomeScreen())),
                      child: const Text("Inicio"))
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}