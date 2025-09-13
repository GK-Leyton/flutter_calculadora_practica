import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Calcbutton extends StatelessWidget {
  final Function callback;
  final String value;
  final double textSized;
  final Color? buttonColor;

  const Calcbutton({super.key, required this.callback, required this.value , required this.textSized , this.buttonColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10),
      child: SizedBox(
        width: 65,
        height: 65,
        child: TextButton(
          style: TextButton.styleFrom(
            backgroundColor: buttonColor,
            foregroundColor: Colors.white,
            padding: EdgeInsets.all(16),
            textStyle: TextStyle(
              fontSize: 27
            )
          ),
          onPressed: () {callback(); },
          child: Center(child: Text(value , 
            style:  GoogleFonts.rubik(
              textStyle: TextStyle(
                fontSize: textSized
              )
            )) ),
        ),
      ),
    );
  }
}
