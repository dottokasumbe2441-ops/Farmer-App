import 'package:farmerapp/homepages/botton_nav.dart';
import 'package:farmerapp/homepages/myhome_page.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Faremer app',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(  
        colorScheme: .fromSeed(seedColor: Colors.green),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key,});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  @override
  Widget build(BuildContext context) {

    return Scaffold(
       appBar: AppBar(
        title: Text('Farmer  Mkononi', style: TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.green,
          fontSize: 25,
        ), ),
        actions: [
          IconButton(
            onPressed: () {}, 
            icon: Icon(Icons.notifications,)),
            SizedBox(width: 10,)
        ],
       ),
       body: MyhomePage(),
       bottomNavigationBar: Bottonnav(),
    );
  }
}
