import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:villabook/src/screens/start_screen.dart';
import 'package:villabook/src/theme/app_theme.dart';
import 'package:villabook/utils/dimensions.dart';

void main() => runApp(const WelcomeScreen());

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(  //se agrego esto
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent
      )
    );
    return MaterialApp(
      title: 'Material App',
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                  height: 200,
                  width: double.infinity,
                  child: Image.asset('assets/images/foto_welcome.jpg',
                      fit: BoxFit.cover)),
              const Text(
                "BiblioTech",
                style: TextStyle(
                  fontSize: 72,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF003366),
                ),
              ),
              const Padding(
                padding: EdgeInsets.all(Dimensions.largePadding),
                child: Text('Bienvenido a BiblioTech, tu tienda especializada en literatura tecnológica. En nuestra colección encontrarás una amplia gama de libros a la venta que abordan temas clave del mundo digital y tecnológico. Desde programación, ingeniería de software, bases de datos e inteligencia artificial, hasta los avances más recientes en redes y desarrollo web, ofrecemos contenido actualizado para estudiantes, profesionales y entusiastas de la tecnología.', 
                textAlign: TextAlign.center,),
                
                )
              ,
              Padding(
                padding: const EdgeInsets.all(Dimensions.largePadding),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                      onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const StartScreen())),
                      child: const Text("Empezar")
                      ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}