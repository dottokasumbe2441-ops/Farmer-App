import 'package:flutter/widgets.dart';

class IntroInfo extends StatelessWidget {
  const IntroInfo({super.key, required this.infoText});
  final String infoText;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
            width: 350,
            child: Text(infoText,
             textAlign: TextAlign.center,
             style: TextStyle(
              fontWeight: FontWeight.normal
              ),
             ),
          );
  }
}