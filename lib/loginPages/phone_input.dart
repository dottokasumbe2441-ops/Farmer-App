import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class PhoneInput extends StatefulWidget {
  const new({super.key, required this.onSave});
  final Function(String?) onSave;

  @override
  State<PhoneInput> createState() => _PhoneInputState();
}

class _PhoneInputState extends State<PhoneInput> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: TextFormField(
        maxLength: 10,
        keyboardType: TextInputType.number,
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly
        ],
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16)
          ),
          hint: Text("eg. 07..."),
          label: Text('Phone Number'),
        ),
        validator: (value) {
          if(value == null || value.isEmpty || value.trim() == '') return "This field is required";
          if(value.length < 10) return "Phone number should have 10 charecter";
          return null;
        },
        onSaved: widget.onSave, 
      ),
    );
  }
}