import 'package:flutter/material.dart';

class Coustombutton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color theame;
  const Coustombutton({
    super.key,
    required this.text,
    required this.onPressed,
    required this.theame,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        height: 50,
        width: 250,
        decoration: BoxDecoration(
          color: theame,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.shield_outlined, color: Colors.blue),
              Text(text, style: TextStyle(color: Colors.white, fontSize: 17)),
            ],
          ),
        ),
      ),
    );
  }
}
