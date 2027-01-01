import 'package:farmerapp/homepages/all_hot_post.dart';
import 'package:farmerapp/homepages/all_post_card.dart';
import 'package:farmerapp/homepages/botton_nav.dart';
import 'package:material_ui/material_ui.dart';

class MyhomePage extends StatefulWidget {
  const new({super.key, required this.userInfomation});
  final List userInfomation;

  @override
  State<MyhomePage> createState() => _MyhomePageState();
}

class _MyhomePageState extends State<MyhomePage> {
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
       bottomNavigationBar: Bottonnav(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             Padding(
               padding: const EdgeInsets.symmetric(horizontal: 15),
               child: Text(widget.userInfomation.isEmpty ? "welcome Gest" : "welcome ${widget.userInfomation[0]}", style: TextStyle(
                  fontSize: 20,
                  color: const Color.fromARGB(174, 0, 0, 0),
                  fontWeight: FontWeight.bold
                 ),),
            
             ),
             SizedBox(height: 20,),
             AllHotPost(),
             SizedBox(height: 50,),
             Padding(
               padding: const EdgeInsets.symmetric(horizontal: 20),
               child: Text('Recommended for you', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),),
             ),
             SizedBox(height: 20,),
             AllPostCard()    
          ],
        ),
      ),
    );
  }
}