import 'package:material_ui/material_ui.dart';

class Bottonnav extends StatefulWidget {
  const new({super.key});

  @override
  State<Bottonnav> createState() => _BottonnavState();
}

class _BottonnavState extends State<Bottonnav> {
  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'You')
    ]);
  }
}