import 'package:farmerapp/homepages/hot_post.dart';
import 'package:flutter/widgets.dart';

class AllHotPost extends StatefulWidget {
  const new({super.key});

  @override
  State<AllHotPost> createState() => _AllHotPostState();
}

class _AllHotPostState extends State<AllHotPost> {
  List <(String, String, int)> myposts = [
    ('maize.jpeg', 'Fresh Maize' , 20),
    ('beans.jpeg', 'Quality Beans' , 15),
    ('rice.jpeg', 'Premium Rice' , 25),
    ('tomatoo.jpeg', 'Ripe Tomatoes' , 10),
    ('wheat.jpeg', 'Fresh Wheat' , 7),
  ];
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 250,
      child: ListView.builder(
        itemCount: myposts.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return HotPost(image: myposts[index].$1, crop: myposts[index].$2, discount:  myposts[index].$3,);
      }),
    );
  }
}