import 'package:flutter/material.dart';

class ItemTrate  extends StatelessWidget{
  final String text;
  final IconData icon;
  const ItemTrate({super.key, required this.text, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon,size: 20, color: Colors.white70,),
        Text(text, style: TextStyle(fontSize: 15,color: Colors.white70),)
      ],
    );
  }
}