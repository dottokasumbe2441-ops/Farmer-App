import 'package:flutter/widgets.dart';

class LoginOption extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.asset('images/apple.png', width: 80, height: 80, fit: BoxFit.cover,)),
        SizedBox(width: 20,),
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.asset('images/google.jpeg', width: 80, height: 80, fit: BoxFit.cover,)),
      ],
    );
  }
}