import 'package:material_ui/material_ui.dart';

class EmailInput extends StatefulWidget {
  const new({super.key, required this.onSave});
  final Function(String?) onSave;

  @override
  State<EmailInput> createState() => _EmailInputState();
}

class _EmailInputState extends State<EmailInput> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: TextFormField(
        maxLength: 100,
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16)
          ),
          hint: Text("eg. example@gmail.com"),
          label: Text('Enter your email'),
          counter: Text('')
        ),
        validator: (value) {
          if(value == null || value.isEmpty || value.trim() == '') {
            return "This field is required";
          }
           if(!value.contains('@')) {
            return "Email should have @ character";
          }
          if(!value.contains('.')) {
             return "Email should have . character";
          }
          return null;
        },
        onSaved: widget.onSave, 
      ),
    );
  }
}