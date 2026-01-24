import 'package:flutter/material.dart';
import 'package:meal_recipe_app/data/meal_data.dart';
import 'package:meal_recipe_app/models/meals_model.dart';
import 'package:meal_recipe_app/screens/meal_data_screen.dart';
import 'package:meal_recipe_app/widget/item_trate.dart';

class MealsScreen extends StatelessWidget {
  final String title;
  final String catId;
  const MealsScreen({required this.title, required this.catId, super.key});

  @override
  Widget build(BuildContext context) {
    List<MealsModel> filteredMeals = meal.where((meal) {
      return meal.category.contains(catId);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          title,
          style: TextStyle(
            fontSize: 30,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.transparent,
      ),
      body: ListView.builder(
        itemCount: filteredMeals.length,
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      MealDataScreen(meal: filteredMeals[index]),
                ),
              );
            },

            child: Card(
              clipBehavior: Clip.hardEdge,
              elevation: 2,

              child: Stack(
                children: [
                  Hero(
                    tag: filteredMeals[index].id,
                    child: AspectRatio(     
                      aspectRatio: 16 / 9,      //make the images looks same size 
                      child: Image.network(
                        filteredMeals[index].imgURL,
                        fit: BoxFit.cover,
                        width: double.infinity,
                      ),
                    ),
                  ),

                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      color: Colors.black54,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 6,
                          horizontal: 12,
                        ),
                        child: Column(
                          children: [
                            Text(
                              filteredMeals[index].title,
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                ItemTrate(
                                  icon: Icons.access_time,
                                  text: filteredMeals[index].duration
                                      .toString(),
                                ),
                                ItemTrate(
                                  icon: Icons.work,
                                  text: filteredMeals[index].complexcity.name,
                                ),
                                ItemTrate(
                                  icon: Icons.attach_money,
                                  text: filteredMeals[index].affordebility.name,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
