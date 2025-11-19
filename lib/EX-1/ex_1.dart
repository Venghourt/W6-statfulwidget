import 'package:flutter/material.dart';

void main() => runApp(
  MaterialApp(
    home: Scaffold(
      appBar: AppBar(title: const Text("Custom buttons")),
      body: Center(child: CustomButton()),
    ),
  ),
);

class CustomButton extends StatefulWidget {
  const CustomButton({super.key});

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  bool isSelected = false;

  String get label => isSelected ? "Selected" : "Not Selected";

  Color get textColor => isSelected ? Colors.white : Colors.black;

  Color get backgroundColor => isSelected ? const Color(0xFF2196f3) : const Color(0xFFe4f2fd);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 400,
      height: 100,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
        ),
        onPressed: () => {
          setState(() {
            isSelected = !isSelected;
          })
        },
        child: Center(
          child: Text(
            label, 
            style: TextStyle(
              color: textColor,
              fontSize: 30
              )
            ),
        ),
      ),
    );
  }
}
