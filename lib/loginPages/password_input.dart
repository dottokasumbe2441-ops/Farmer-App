import 'package:material_ui/material_ui.dart';

class PasswordInput extends StatefulWidget {
  const new({super.key, required this.labelText, required this.onSave, required this.helpetText});
  final String labelText, helpetText;
  final Function(String?) onSave;


  @override
  State<PasswordInput> createState() => _PasswordInputState();
}

class _PasswordInputState extends State<PasswordInput> {
  bool _hiden = true;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: TextFormField(
        obscureText: _hiden,
        maxLength: 50,
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          helper: Text(widget.helpetText, style: TextStyle(color: Colors.red),),
          hint: Text("password"),
          label: Text(widget.labelText),
          suffix: GestureDetector(
            onTap: () {
              setState(() {
                _hiden = !_hiden;
              });
            },
            child:_hiden ? Icon(Icons.visibility): Icon(Icons.visibility_off)
          ),
        ),
        validator: (value) {
          if(value == null || value.isEmpty || value.trim() == '') return "This field is required";
          if(value.length < 6) return "password should be have atleast 6 characters";
          return null;
        },
        onSaved: widget.onSave, 
      ),
    );
  }
}