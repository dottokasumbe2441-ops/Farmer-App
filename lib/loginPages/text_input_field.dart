import 'package:material_ui/material_ui.dart';

class TextInputField extends StatefulWidget {
  const new({
    super.key,
    required this.hintText,
    required this.labelText,
    required this.maxlength,
    required this.onSave

    });
  final String labelText, hintText;
  final int maxlength;
  final Function(String?) onSave;

  @override
  State<TextInputField> createState() => _TextInputFieldState();
}

class _TextInputFieldState extends State<TextInputField> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: TextFormField(
        maxLength: widget.maxlength,
        decoration: InputDecoration(
          hint: Text(widget.hintText),
          label: Text(widget.labelText),
          counter: Text(''),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
          )
        ),
        validator: (value) {
          if(value == null || value.isEmpty || value.trim() == '') return 'field is required';
          return null;
        },
        onSaved: widget.onSave,
        
      ),
    );
  }
}