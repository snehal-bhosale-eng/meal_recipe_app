import 'package:flutter/material.dart';
import 'package:meal_recipe_app/screens/data/category_data.dart';
import 'package:meal_recipe_app/screens/meals_screen.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Category",
          style: const TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.transparent,
      ),

      body: GridView(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, //items in one row(2)
          mainAxisSpacing: 20, //spacing between columns(horizontal)
          crossAxisSpacing: 20, //spacing between columns(vertical)
          childAspectRatio: 1,
        ),

        children: List.generate(category.length, (index) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MealsScreen(
                      title: category[index].title,
                      catId: category[index].id,
                    ),
                  ),
                );
              },
              // for colouring the meal container
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(
                    colors: [
                      category[index].color.withOpacity(0.55),
                      category[index].color.withOpacity(0.9),
                    ],
                    begin: AlignmentGeometry.bottomLeft,
                    end: AlignmentGeometry.bottomRight,
                  ),
                ),

                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Center(
                    child: Text(
                      category[index].title,
                      style: const TextStyle(fontSize: 20, color: Colors.white),
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
