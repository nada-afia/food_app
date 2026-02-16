import 'package:flutter/material.dart';
import 'package:food_app/model/burger.dart';
import 'package:food_app/widgets/detailes%20_widget.dart';

class IconWidget extends StatelessWidget {
  final BurgerModel burger;
  const IconWidget({super.key, required this.burger});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context,
            MaterialPageRoute(builder:(context)=> DataWidget(burger: burger,)));
      },
      child: Container(
        width: 185,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Image.asset( burger.image,width: 120,height: 120,)),
            Text(burger.name,style: TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 16,
            ),),
            Text(burger.shop,style: TextStyle(fontWeight: FontWeight.w500,fontSize: 14),),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
              Row(
                children: [
                  Icon(Icons.star,color: Colors.yellow,),
                Text('${burger.rating}'),
                ],
              ),
              Icon(Icons.favorite_border_rounded),
            ],),
          ],
        ),
      ),
    );
  }
}
