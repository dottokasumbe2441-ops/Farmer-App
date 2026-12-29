import 'package:material_ui/material_ui.dart';

class HotPost extends StatelessWidget {
  const HotPost({
    super.key, 
    required this.image, 
    required this.crop, 
    required this.discount
    });
  final String image, crop;
  final int discount;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
         child: Stack(
          alignment: Alignment.bottomCenter,
            children: [
              Image.asset(
                'images/$image',
                width: 350,
                height: 250,
                fit: BoxFit.cover,
                ),
               Container(
                width: 350,
                height: 250,
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      const Color.fromARGB(57, 0, 0, 0),
                      Colors.black
                    ]
                  )
                ),
                 child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Direct from Farmers', style: TextStyle(color: Colors.white, fontSize: 15),),
                        Text(crop, style: TextStyle(color: Colors.white, fontSize: 30)),
                        Text('Shop now', style: TextStyle(color: Colors.white)),
                      ],
                    ),
                    Column(
                       mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text('${discount.toString()}%', style: TextStyle(color: Colors.white, fontSize: 50)),
                        Text('DISCOUNT', style: TextStyle(color: Colors.white,),),
                      ],
                    )
                  ],
                 ),
               ) 
            ],
         ),
      ),
    );
  }
}