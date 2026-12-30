import 'package:material_ui/material_ui.dart';

class PostCard extends StatefulWidget {
  const PostCard({
    super.key,
    required this.imageLink,
    required this.productName,
    required this.amount,
    required this.price,
    required this.rate
  });
  final String imageLink, productName, amount;
  final int price, rate;

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: BoxDecoration(
          color: const Color.fromARGB(30, 76, 175, 79),
          borderRadius: BorderRadius.circular(10)
        ),
        padding: EdgeInsets.all(12),
        
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(10),
              child: Image.asset('images/${widget.imageLink}', width: 90, height: 90, fit: BoxFit.cover,)),
              SizedBox(width: 20,),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.productName, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),),
                Text('${widget.price} per ${widget.amount}'),
                SizedBox(height: 10,),
                SizedBox(width: 200,  height: 10,
                 child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: widget.rate,
                  itemBuilder: (context, index) {
                     return Icon(Icons.star, color: Colors.amber, size: 20,);
                 }),
                )
              ],
            ),
            Spacer(),
            IconButton(onPressed: () {}, icon: Icon(Icons.arrow_forward_ios_sharp, color: Colors.green,))
          ],
        ),
      )
    );
  }
}