import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meal_recipe_app/models/meals_model.dart';
import 'package:meal_recipe_app/provider/fevorite_provider.dart';
import 'package:meal_recipe_app/screens/meal_data_screen.dart';
import 'package:meal_recipe_app/widget/sceleton._text.dart';

class FevouriteScreen extends ConsumerWidget {
  const FevouriteScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<MealsModel> favoriteMeals = ref.watch(
      favoriteMealProvider,
    ); //list of fav meals
    final bool isLoading = favoriteMeals.isEmpty;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Fevorite Screen",
          style: TextStyle(fontSize: 30, color: Colors.white),
        ),
        backgroundColor: Colors.transparent,
      ),

      body: isLoading
          ? Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: const [
                  SkeletonText(width: 220, height: 24),
                  SizedBox(height: 16),
                  SkeletonText(width: double.infinity, height: 180),
                  SizedBox(height: 12),
                  SkeletonText(width: 180),
                  SizedBox(height: 8),
                  SkeletonText(width: 140),
                ],
              ),
            )
          : favoriteMeals.isEmpty
          ? Center(
              child: Text(
                "no fevrite meal added",
                style: TextStyle(fontSize: 20, color: Colors.white),
              ),
            )
          : ListView.builder(
              itemCount: favoriteMeals.length,
              itemBuilder: (context, index) {
                final MealsModel meal = favoriteMeals[index];

                return InkWell(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => MealDataScreen(meal: meal),
                    ),
                  ),
                  child: Card(
                    margin: EdgeInsets.all(16),
                    clipBehavior: Clip.hardEdge,
                    elevation: 2,

                    child: Stack(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Hero(
                            tag: meal.id,
                            child:AspectRatio(aspectRatio: 16/9,
                            child: Image.network(
                              meal.imgURL,
                              height: 180,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                            ),
                            
                          ),
                        ),
                        

                        Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Positioned(
                              
                              bottom: 0,
                              left: 0,
                              right: 0,
                            
                              child: Container(
                                width: double.infinity,
                                color: Colors.black54,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 6,
                                    horizontal: 16,
                                  ),
                                  child: Text(
                                    meal.title,
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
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
