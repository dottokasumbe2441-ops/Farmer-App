import 'package:material_ui/material_ui.dart';

class LoginBtn extends StatelessWidget {
  const new({super.key, 
             required this.content, 
             required this.borderControl,
             required this.pageHolder
          });
  final String content;
  final bool borderControl;
  final Function() pageHolder;

  @override
  Widget build(BuildContext context) {
    return Center(
              child: GestureDetector(
                onTap: pageHolder, 
                  child: Container(
                   width: 350,
                   height: 40, 
                   decoration: BoxDecoration(
                     color: borderControl ? Colors.green : const Color.fromARGB(21, 76, 175, 79),
                     borderRadius: BorderRadius.circular(16),
                     border: Border.all(color: Colors.green, width: 1)
                   ),
                   child: Center(child: Text(content, style: TextStyle(
                    color: borderControl ?  const Color.fromARGB(197, 255, 255, 255) : const Color.fromARGB(207, 0, 0, 0), 
                    fontSize: 18, fontWeight: FontWeight.bold),),),
                ),
              ),
            );
  }
}