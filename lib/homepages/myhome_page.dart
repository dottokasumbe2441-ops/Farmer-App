import 'package:farmerapp/homepages/all_hot_post.dart';
import 'package:farmerapp/homepages/all_post_card.dart';
import 'package:material_ui/material_ui.dart';

class MyhomePage extends StatefulWidget {
  const new({super.key, required this.name});
  final String name;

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
            child: Text(
              'Welcome ${widget.name}!',
              style: TextStyle(
                fontSize: 20,
                color: Colors.blue,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: 20),
          AllHotPost(),
          SizedBox(height: 50),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'Recommend for you',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
          ),
          SizedBox(height: 20),
          AllPostCard(),
        ],
      ),
    );
  }
}
