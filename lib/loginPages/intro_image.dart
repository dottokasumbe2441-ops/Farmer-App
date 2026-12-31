import 'package:flutter/widgets.dart';

class IntroImage extends StatelessWidget {
  const IntroImage({super.key, required this.imageLink});
  final String imageLink;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'images/$imageLink', 
      width: 300, 
      height: 250, 
      fit: BoxFit.cover,
    );
  }
}