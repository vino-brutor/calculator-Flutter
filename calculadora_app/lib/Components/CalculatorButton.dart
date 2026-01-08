import "package:flutter/material.dart";

class CalculatorButton extends StatelessWidget {
  final String text;
  final Color bgColor;
  final Color textColor;
  final VoidCallback onPressed;

  const CalculatorButton({
    super.key,
    required this.text,
    required this.bgColor,
    required this.textColor,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    // return GestureDetector(
    //   onTap: onPressed,
    //   child: Container(
    //     alignment: .center,
    //     //usando box decoration que nos permite usar um circulo
    //     decoration: BoxDecoration(shape: BoxShape.circle, color: bgColor),
    //     width: 90,
    //     height: 90,
    //     child: Text(text, style: TextStyle(color: textColor, fontSize: 40)),
    //   ),
    // );

    //
    return ClipOval(
      // o material é um widget que cria um container com um background color e um border e q funciona com o inkwell
      child: Material(
        color: bgColor,
        child: InkWell(
          onTap: onPressed,
          splashColor: Colors.white.withValues(alpha: 0.3), 
          highlightColor: Colors.white.withValues(alpha: 0.1),
          child: Container(
            alignment: .center,
            //usando box decoration que nos permite usar um circulo
            decoration: BoxDecoration(shape: BoxShape.circle, color: bgColor),
            width: 90,
            height: 90,
            child: Text(text, style: TextStyle(color: textColor, fontSize: 40)),
          ),
        ),
      )
    );
  }
}
