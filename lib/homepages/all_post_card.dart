import 'package:farmerapp/homepages/post_card.dart';
import 'package:material_ui/material_ui.dart';

class AllPostCard extends StatefulWidget {
  const new({super.key});

  @override
  State<AllPostCard> createState() => _AllPostCardState();
}

class _AllPostCardState extends State<AllPostCard> {
  List <(String, String, int, String, int)> postItem = [
    ('coffe.jpeg', 'Coffe', 3000, 'kg', 4), ('unga.jpeg', 'Unga wa Mahindi', 27000, '25kg', 5),
    ('banana.jpeg', 'Bunch of Banana', 10000, 'bunch', 3), ('maharage.jpeg', 'Beans', 2700, 'kg', 5),
    ('vitunguu.jpeg', 'Onion', 2000, 'kg', 4), ('hoho.jpeg', 'bell pepper', 3500, 'kg', 4),
    ('maziwa.jpeg', 'Fresh Milk', 3000, 'Lita', 4), ('asali.jpeg', 'Honey', 3000, 'Lita', 3),
    ('carot.jpeg', 'Carrot', 3000, 'kg', 5), ('karanga.jpeg', 'peanuts', 4000, 'kg', 3),
    ('kuku.jpeg', 'modern-breed chickens', 6000, 'chikcken', 4)
  ];
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
       itemCount: postItem.length,
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
         return PostCard(
          imageLink: postItem[index].$1,
          productName: postItem[index].$2,
          price: postItem[index].$3,
          amount:  postItem[index].$4,
          rate:  postItem[index].$5,
         );
      });
  
  }
}