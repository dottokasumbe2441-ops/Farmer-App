import 'package:farmerapp/loginPages/intro_image.dart';
import 'package:farmerapp/loginPages/intro_info.dart';
import 'package:farmerapp/loginPages/intro_page_three.dart';
import 'package:farmerapp/loginPages/intro_text.dart';
import 'package:material_ui/material_ui.dart';

class IntroPageTwo extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
       body: SingleChildScrollView(
         child: SafeArea(
           child: Column(
            children: [
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: IconButton(onPressed: () {
                       Navigator.pop(context);
                    }, 
                    icon: Icon(Icons.arrow_back)),
                  )
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      width: 100,
                      height: 5,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.green
                      ),
                    ),
           
                  ),
                   Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      width: 100,
                      height: 5,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.green
                      ),
                    ),
                    
                  ),
                   Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      width: 100,
                      height: 5,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: const Color.fromARGB(62, 76, 175, 79)
                      ),
                    ),  
                  )
                ],
              ),
              SizedBox(height: 100,),
              IntroImage(imageLink: 'farmer6.png'),
              SizedBox(height: 50,),
              IntroText(infoText: 'Fresh Harvests at Your Fingertips!'),
              IntroInfo(infoText: 'Browse today’s farm-fresh produce on your phone and order easily anytime, anywhere'),
              SizedBox(height: 170,),
              Center(
                 child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                   child: MaterialButton(
                      onPressed: () {
                        Navigator.push(context,
                         MaterialPageRoute(builder: (context) => const IntroPageThree())
                        );
                      },
                      color: Colors.green,
                      minWidth: 300,
                      padding: EdgeInsets.all(12),
                      child: SizedBox(
                        width: 300,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text("Continue...", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),),
                            SizedBox(width: 10,),
                            Icon(Icons.arrow_forward_outlined, size: 18, color: Colors.white,)
                          ],
                        ),
                      ),
                      ),
                 )
              ),
              SizedBox(height: 50,)
            ],
           ),
         ),
       ),
    );
  }
}