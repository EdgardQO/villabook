import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:villabook/src/theme/app_theme.dart';
import 'package:villabook/utils/app_colors.dart';
import 'package:villabook/utils/dimensions.dart';
void main() => runApp(const TermsScreen());
class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    
     SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: AppColors.primary
    ));   

    return MaterialApp(
      title: 'Material App',
      theme: AppTheme.lightTheme,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Pantalla de términos'),
        ),
        body:  Center(
          child: Padding(
            padding: const  EdgeInsets.all(Dimensions.mediumPadding),
            child: Column(
              children: [
                Text('Términos y Condiciones',
                style: Theme.of( context).textTheme.headlineLarge,
                ),
                const SizedBox(
                  height: Dimensions.mediumPadding,
                ),
               Expanded(
                child:SingleChildScrollView(
                child:  Column(
                  children: [
                    const Text(
                      '''
Al utilizar BiblioTech, una tienda especializada en la venta de libros relacionados con la tecnología, aceptas los siguientes términos y condiciones: los libros ofrecidos, ya sean físicos o digitales, están destinados únicamente a fines personales y educativos, quedando prohibido su uso comercial no autorizado. Todo el contenido está protegido por derechos de autor y normativas legales aplicables.

Los clientes deben proporcionar información veraz al realizar compras y son responsables de mantener la confidencialidad de sus datos personales. Queda estrictamente prohibida la reproducción, distribución o uso indebido del material adquirido.

BiblioTech no se responsabiliza de la exactitud, disponibilidad o integridad del contenido de los libros, ni de daños ocasionados por su mal uso. Nos reservamos el derecho de modificar precios, políticas de venta o suspender cualquier servicio sin previo aviso.

Todas las compras están sujetas a la disponibilidad de stock, y las devoluciones o cambios deberán cumplir con nuestra Política de Garantía y Devolución.

El acceso y uso de nuestros servicios está sujeto a las normativas locales y a nuestra Política de Privacidad. Cualquier disputa o controversia será resuelta conforme a las leyes vigentes.

Al adquirir libros de BiblioTech, aceptas estos términos en su totalidad.'''
                    ),
                    ElevatedButton(
                      onPressed:() => Navigator.pop(context),
                      child: const Text("Cerrar"),
                      ),
                    const SizedBox(
                      height: Dimensions.xlargePadding,
                    ),
                  ],
                ),
                )
              ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}