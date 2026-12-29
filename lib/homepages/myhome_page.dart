import 'package:farmerapp/homepages/all_hot_post.dart';
import 'package:material_ui/material_ui.dart';

class MyhomePage extends StatefulWidget {
  const new({super.key});

  @override
  State<MyhomePage> createState() => _MyhomePageState();
}

class _MyhomePageState extends State<MyhomePage> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           Padding(
             padding: const EdgeInsets.symmetric(horizontal: 15),
             child: Text('Welcome guest!', style: TextStyle(
                fontSize: 20,
                color: Colors.blue,
                fontWeight: FontWeight.bold
               ),),
          
           ),
           SizedBox(height: 20,),
           //product card
           AllHotPost()
      
           
        ],
      ),
    );
  }
}