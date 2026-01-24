import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meal_recipe_app/models/meals_model.dart';
import 'package:meal_recipe_app/provider/fevorite_provider.dart';
import 'package:meal_recipe_app/widget/snackbar.dart';

class MealDataScreen extends ConsumerWidget {
  final MealsModel meal;
  const MealDataScreen({super.key, required this.meal});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<MealsModel> favoriteMeals = ref.watch(favoriteMealProvider);
    final isFav = favoriteMeals.contains(meal);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          meal.title,
          style: TextStyle(fontSize: 20, color: Colors.white),
        ),

        actions: [
          IconButton(
            onPressed: () {
             final wasAdd= 
             ref.read(favoriteMealProvider.notifier).toggleMealFavStatus(meal);
             showSnackbar(context, wasAdd: wasAdd);
             
            },
            
            icon: AnimatedSwitcher(
              duration: Duration(milliseconds: 100),
              transitionBuilder: (child, animation) {
                return RotationTransition(turns: Tween(begin: 0.5, end: 1.0).animate(animation), child: child,);
              },

              child: Icon(
                isFav ? Icons.favorite : Icons.favorite_border,
                color: isFav ? Colors.red : Colors.white,
                key: ValueKey(isFav) ,
              ),
            ),
          ),
        ],
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: meal.id,
              child:AspectRatio(aspectRatio: 16/9,
              child: Image.network(meal.imgURL, 
              width: double.infinity,
              height: 300)
              )
              ),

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
            ...meal.ingredients.map((item) {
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

            ...meal.steps.map((item) {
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
                _buildBoolText("Gluten Free:", meal.isGlutenFree),
                _buildBoolText("Lactose Free:", meal.isLactoseFree),
                _buildBoolText("Vegan:", meal.isVegen),
                _buildBoolText("Vegetarian:", meal.isVegetarin),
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
