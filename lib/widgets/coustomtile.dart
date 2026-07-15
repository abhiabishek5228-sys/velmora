import 'package:flutter/material.dart';

class Coustomtile extends StatelessWidget {
  final IconData leading;
  final String tittle;
  final String sub;
  final IconButton? arrow;

  const Coustomtile({
    super.key,
    required this.leading,
    required this.tittle,
    required this.sub,
    required this.arrow,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(leading, color: Colors.black),
      title: Text(tittle, style: TextStyle(color: Colors.white)),
      subtitle: Text(
        sub,
        style: TextStyle(
          color: Colors.white,
          fontStyle: FontStyle.italic,
          fontSize: 10,
        ),
      ),
      trailing: arrow,
    );
  }
}
