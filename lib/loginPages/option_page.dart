import 'package:farmerapp/homepages/myhome_page.dart';
import 'package:farmerapp/loginPages/login_btn.dart';
import 'package:farmerapp/loginPages/login_option.dart';
import 'package:material_ui/material_ui.dart';

class OptionPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 200,),
              Text('Welcome Farmer Mkononi!', style: TextStyle(color: Colors.green, fontSize: 18, fontWeight: FontWeight.bold),),
              SizedBox(height: 30,),
              LoginBtn(content: "Login Now", borderControl: true),
              SizedBox(height: 30,),
              LoginBtn(content: "Create Account", borderControl: false),
              SizedBox(height: 30,),
              Text('Countie with ', style: TextStyle(fontWeight: FontWeight.bold),),
              SizedBox(height: 30,),
              LoginOption(),
              SizedBox(height: 30,),
              GestureDetector(
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const MyhomePage())
                    );
                },
                child: Text("Continue without Account", style: TextStyle(color: Colors.green,),))
            ],
          ),
        ))
    );
  }
}