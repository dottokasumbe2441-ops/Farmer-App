import 'package:farmerapp/loginPages/email_input.dart';
import 'package:farmerapp/loginPages/phone_input.dart';
import 'package:farmerapp/loginPages/set_password_page.dart';
import 'package:farmerapp/loginPages/text_input_field.dart';
import 'package:material_ui/material_ui.dart';

class RegisterPage extends StatefulWidget {
  const new({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  String genderSelected = 'male';
  bool _maleColor = true;
  bool _femaleColor = false;
  List<String> userInfo = [];
  String firstName = '', lastName = '', userEmail = '', phone = '';
  final _globakFormKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Form(
            key: _globakFormKey,
            child: Center(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  Icon(Icons.person, size: 90, color: Colors.green,),
                  Text('Create Account', style: TextStyle(
                    color: const Color.fromARGB(180, 0, 0, 0), 
                    fontSize: 18,
                    fontWeight: FontWeight.bold
                  ),),
                  SizedBox(height: 20,),
          
//personal Information    
                 Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: const Color.fromARGB(17, 76, 175, 79),
                    ),
                    padding: EdgeInsets.all(10),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Text('Personal Information', style: TextStyle(color: Colors.green),)
                          ], 
                          
                        ),
                        SizedBox(height: 20,),
                      TextInputField(
                         hintText: 'eg. Dotto', 
                         labelText: 'First Name', 
                         maxlength: 50,
                         onSave: (value) {
                            setState(() {
                              firstName = value!;
                            });
                         },
                      ),
                      SizedBox(height: 10,),
                      TextInputField(
                         hintText: 'eg. Kasumbe', 
                         labelText: 'Sir Name',
                         maxlength: 50,
                         onSave: (value) {
                           setState(() {
                             lastName = value!;
                           });
                         },
                      ),
                      ],
                    ),
                  ),
                 SizedBox(height: 20,), 

//contact information
                 Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: const Color.fromARGB(17, 76, 175, 79),
                    ),
                    padding: EdgeInsets.all(10),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Text('Contact Information', style: TextStyle(color: Colors.green),)
                          ], 
                          
                        ),
                        SizedBox(height: 20,),
                      EmailInput(onSave: (value) {
                          setState(() {
                            userEmail = value!;
                          });
                      }),
                      SizedBox(height: 10,),
                      PhoneInput(onSave: (value) {
                        setState(() {
                          phone = value!;
                        });
                      })
                      ],
                    ),
                  ),
                  SizedBox(height: 10,), 

//gender Container
                 Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: const Color.fromARGB(17, 76, 175, 79),
                    ),
                    padding: EdgeInsets.all(10),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Text('Select your Gender', style: TextStyle(color: Colors.green),)
                          ],
                        ),
                        SizedBox(height: 20,),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  genderSelected = 'male';
                                  _maleColor = true;
                                  _femaleColor = false;
                                });
                              },
                              child: Container(
                                width: 160,
                                decoration: BoxDecoration(
                                  color:_maleColor ? Colors.green : const Color.fromARGB(13, 76, 175, 79),
                                  borderRadius: BorderRadius.circular(16)
                                ),
                                padding: EdgeInsets.all(10),
                                child: Center(child: Text('Male')),
                              ),
                            ),

                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  genderSelected = 'famale';
                                  _maleColor = false;
                                  _femaleColor = true;
                                });
                              },
                              child: Container(
                                width: 160,
                                decoration: BoxDecoration(
                                  color: _femaleColor ? Colors.green : const Color.fromARGB(13, 76, 175, 79),
                                  borderRadius: BorderRadius.circular(16)
                                ),
                                padding: EdgeInsets.all(10),
                                child: Center(child: Text('Female')),
                              ),
                            )
                          ],
                        )
                        
                      ],
                    ),
                  ),
                  SizedBox(height: 30,),
//Submit Button
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: MaterialButton(
                      onPressed: () {
                        if(_globakFormKey.currentState!.validate()) {
                          _globakFormKey.currentState!.save();
                          userInfo = [firstName, lastName, userEmail, phone, genderSelected];
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) =>  SetPasswordPage(userInfomation: [...userInfo],))
                          );
                        }
                        return;
                      }, 
                      color: Colors.green,
                      minWidth: 300,
                      padding: EdgeInsets.all(10),
                      child: Text('Save & Countinue', style: TextStyle(fontSize: 18),),
                      
                      ),
                  )
                ],
              ),
            ),
          )),
        ),
      )
    );
  }
}