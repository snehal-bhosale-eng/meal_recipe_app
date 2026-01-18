import 'package:flutter/material.dart';
import 'package:meal_recipe_app/models/meals_model.dart';

class MealDataScreen extends StatefulWidget {
  final MealsModel meal;
  const MealDataScreen({super.key, required this.meal});

  @override
  State<MealDataScreen> createState() => _MealDataScreenState();
}

class _MealDataScreenState extends State<MealDataScreen> {
  bool _isfave= false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.meal.title,
          style: TextStyle(fontSize: 20, color: Colors.white),
        ),
        
        actions: [
          IconButton(onPressed:() {
            setState(() {
              _isfave=!_isfave;
            });
            
          }, icon:Icon( _isfave?Icons.favorite:Icons.favorite_border))
        ],
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(widget.meal.imgURL, width: double.infinity, height: 300),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                "Ingredients",
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  color: Colors.redAccent,
                ),
              ),
            ),

            //to seprate items from the list and display
            ...widget.meal.ingredients.map((item) {
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(item, style: TextStyle(color: Colors.white)),
              );
            }),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                "Steps to cook",
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  color: Colors.redAccent,
                ),
              ),
            ),

            ...widget.meal.steps.map((item) {
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  item,
                  style: const TextStyle(color: Colors.white),
                  textAlign: TextAlign.center,
                ),
              );
            }),

            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                "Meal Details",
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  color: Colors.redAccent,
                ),
              ),
            ),

            GridView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // 2 items per row
                crossAxisSpacing: 12, //space between columns
                mainAxisSpacing: 12, //space between row
                childAspectRatio: 4, // makes each item look like a row
              ),
              children: [
                _buildBoolText("Gluten Free:", widget.meal.isGlutenFree),
                _buildBoolText("Lactose Free:", widget.meal.isLactoseFree),
                _buildBoolText("Vegan:", widget.meal.isVegen),
                _buildBoolText("Vegetarian:", widget.meal.isVegetarin),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Row _buildBoolText(String lable, bool value) {
    return Row(
      children: [
        Text(lable, style: TextStyle(color: Colors.white)),
        SizedBox(width: 20),
        Text(
          value ? "YES" : "NO",
          style: TextStyle(color: value ? Colors.green : Colors.red),
        ),
      ],
    );
  }
}
