import 'package:flutter/widgets.dart';

class IntroText extends StatelessWidget {
  const IntroText({super.key, required this.infoText});
  final String infoText;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
            width: 300,
            child: Text(infoText,
             textAlign: TextAlign.center,
             style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 22,
              ),
             ),
          );
  }
}