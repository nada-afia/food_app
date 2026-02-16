import 'package:flutter/material.dart';
import 'package:food_app/model/burger.dart';
import 'package:food_app/widgets/category.dart';
import 'package:food_app/widgets/icon.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex=0;
  @override
  Widget build(BuildContext context) {
    List<String> category=["All","Combos", "Sliders", "Classic", "Beverages"];
    List<BurgerModel> allBurgersData = [
      BurgerModel(
        name: "Cheeseburger Wendy's Burger",
        shop: "Wendy's Burger",
        price: 8.24,
        rating: 4.9,
        time: "26 mins",
        image: "assets/images/burger_wendy.png",
        description: "The Cheeseburger Wendy's Burger is a classic fast food burger that packs a punch of flavor in every bite. Made with a juicy beef patty cooked to perfection, it's topped with melted American cheese, crispy lettuce, ripe tomato, and crunchy pickles.",
        spicy: 0.3,
        portion: 2,
        category: "All",
        isFavorite: false,
      ),
      BurgerModel(
        name: "Hamburger Veggie Burger",
        shop: "Veggie Burger",
        price: 9.99,
        rating: 4.8,
        time: "14 mins",
        image: "assets/images/burger_veggie.png",
        description: "Enjoy our delicious Hamburger Veggie Burger, made with a savory blend of fresh vegetables and herbs, topped with crisp lettuce, juicy tomatoes, and tangy pickles, all served on a soft, toasted bun.",
        spicy: 0.1,
        portion: 1,
        category: "All",
        isFavorite: true,
      ),
      BurgerModel(
        name: "Hamburger Chicken Burger",
        shop: "Chicken Burger",
        price: 12.48,
        rating: 4.6,
        time: "42 mins",
        image: "assets/images/burger_chicken.png",
        description: "Our chicken burger is a delicious and healthier alternative to traditional beef burgers, perfect for those looking for a lighter meal option. Try it today and experience the mouth-watering flavors of our Hamburger Chicken Burger!",
        spicy: 0.6,
        portion: 2,
        category: "All",
        isFavorite: false,
      ),
      BurgerModel(
        name: "Hamburger Fried Chicken Burger",
        shop: "Fried Chicken Burger",
        price: 10.50,
        rating: 4.5,
        time: "28 mins",
        image: "assets/images/burger_fried.png",
        description: "A crispy and succulent fried chicken patty, topped with fresh lettuce, tomato, and a tangy special sauce, all nestled in a soft, toasted bun. A satisfying crunch in every bite!",
        spicy: 0.8,
        portion: 1,
        category: "All",
        isFavorite: false,
      ),
      BurgerModel(
        name: "Hamburger Fried Chicken Burger",
        shop: "Fried Chicken Burger",
        price: 10.50,
        rating: 4.5,
        time: "28 mins",
        image: "assets/images/burger_fried.png",
        description: "A crispy and succulent fried chicken patty, topped with fresh lettuce, tomato, and a tangy special sauce, all nestled in a soft, toasted bun. A satisfying crunch in every bite!",
        spicy: 0.8,
        portion: 1,
        category: "All",
        isFavorite: false,
      ),
      BurgerModel(
        name: "Hamburger Fried Chicken Burger",
        shop: "Fried Chicken Burger",
        price: 10.50,
        rating: 4.5,
        time: "28 mins",
        image: "assets/images/burger_fried.png",
        description: "A crispy and succulent fried chicken patty, topped with fresh lettuce, tomato, and a tangy special sauce, all nestled in a soft, toasted bun. A satisfying crunch in every bite!",
        spicy: 0.8,
        portion: 1,
        category: "All",
        isFavorite: false,
      ),
    ];

    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
          body: Padding(
            padding: const EdgeInsets.all(19.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset('assets/images/logo.png',width: 129,height: 51,),
                Text('Order your favourite food!',style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF6A6A6A)
                ),),
                SizedBox(height: 14,),
                 SizedBox(
                   height: 50,
                   child: ListView.builder(
                     scrollDirection: Axis.horizontal,
                     itemCount: category.length,
                     itemBuilder: (context, index) {
                     return CategoryWidget(isSelected: selectedIndex==index,
                       name: category[index],
                       onTap: () { setState(() {
                         selectedIndex=index;
                       }); },);
                   }, ),
                 ),
                SizedBox(height: 19,),
                Expanded(
                  child: GridView.builder(
                    itemCount: allBurgersData.length,
                       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(

                        crossAxisSpacing: 16,
                         mainAxisSpacing: 16,
                         childAspectRatio: 0.8,
                           crossAxisCount: 2
                       ),
                       itemBuilder: (BuildContext context, int index) {
                         return IconWidget(burger: allBurgersData[index],);
                       },
                     ),
                ),
              ],
            ),
          ),
      ),
    );
  }
}
