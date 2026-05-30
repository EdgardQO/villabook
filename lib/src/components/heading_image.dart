import 'package:flutter/material.dart'; //sesion2, fue creado todo el widget desde cero
import 'package:villabook/utils/app_colors.dart';
import 'package:villabook/utils/dimensions.dart';

class HeadingImage extends StatelessWidget {
  final String imagePath;
  final String title;
  const HeadingImage({super.key, required this.imagePath, required this.title});

  @override
  Widget build(BuildContext context) {
    return Stack(
      //Sesion2
      children: [
        //sesion2
        SizedBox(
            //Sesion 2
            height: 200,
            width: double.infinity,
            child: Image.asset(
              imagePath,
              fit: BoxFit.cover,
            ) //sesion 2
            ),
        Positioned(
            //sesion2
            bottom: Dimensions.mediumPadding, //sesion2
            right: Dimensions.smallPadding, //sesion2
            child: Text(title,
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    //sesion2
                    color: AppColors.onSecondary)) //sesion2
            ) //sesion2
      ], //sesion2
    ); //sesion2
  }
}
