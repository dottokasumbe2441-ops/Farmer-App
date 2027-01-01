import 'package:farmerapp/homepages/myhome_page.dart';
import 'package:farmerapp/loginPages/password_input.dart';
import 'package:material_ui/material_ui.dart';

class SetPasswordPage extends StatefulWidget {
  const new({super.key, required this.userInfomation});
  final List userInfomation;
  @override
  State<SetPasswordPage> createState() => _SetPasswordPageState();
}

class _SetPasswordPageState extends State<SetPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  String password1 = '', password2 = '';
  List userInfo = [];
  String _helper = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    Icon(Icons.key, size: 90, color: Colors.green,),
                    Text('Account Password', style: TextStyle(
                      color: const Color.fromARGB(180, 0, 0, 0), 
                      fontSize: 18,
                      fontWeight: FontWeight.bold
                    ),),
                    SizedBox(height: 20,),
          
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: const Color.fromARGB(17, 76, 175, 79),
                      ),
                      padding: EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Text('Set Password', style: TextStyle(color: Colors.green),)
                            ], 
                            
                          ),
                          SizedBox(height: 20,),
                        PasswordInput(
                          helpetText: _helper,
                          labelText: "Enter your Password", 
                          onSave: (value) {
                            setState(() {
                              password1 = value!;
                            });
                          },
                          
                          ),
                        SizedBox(height: 10,),
                        PasswordInput(
                          helpetText: _helper,
                          labelText: "Confirm Password",
                          onSave: (value) {
                            setState(() {
                              password2 = value!;
                            });
                          },  
                        ),
                          
                      ],
                      ),
                    ),
                   SizedBox(height: 20,), 
          
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: MaterialButton(
                        onPressed: () {
                          if(_formKey.currentState!.validate()) {
                            
                            if(password1 != password2) {
                              _formKey.currentState!.save();
                                 setState(() {
                                   _helper = "Password filed should match";
                                 });
                                 return;
                            }
                            userInfo = [...widget.userInfomation, password1];
                            Navigator.pushAndRemoveUntil(
                              context, 
                              MaterialPageRoute(builder: (context) => MyhomePage(userInfomation: userInfo,)),
                              (Route<dynamic> route) => false);
                            
                          }
                          return;
                        }, 
                        color: Colors.green,
                        minWidth: 300,
                        padding: EdgeInsets.all(16),
                        child: Text('Save & Countinue', style: TextStyle(fontSize: 18),),
                        
                        ),
                    )
          
               ],
            )),
                
           )),
        )) );
  }
}