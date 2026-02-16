import 'package:flutter/material.dart';

class CategoryWidget extends StatelessWidget {
  final String name;
  final bool isSelected;
  final VoidCallback onTap;
  const CategoryWidget({super.key, required this.isSelected, required this.name, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 50,
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 15),
        decoration: BoxDecoration(
          color:isSelected? Color(0xFFEF2A39) : Colors.grey.shade300,
          borderRadius: BorderRadius.circular(20),
        ),
        child:Text(name,style: TextStyle(
            color: isSelected?Colors.white:Colors.black
        ),) ,
      ),
    );
  }
}
