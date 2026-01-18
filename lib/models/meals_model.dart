enum Complexcity { simple, challenging, hard }

enum Affordebility { affordable, highprice, luxurious }

class MealsModel {
  final String id;
  final List<String> category;
  final String title;
  final String imgURL;
  final List<String> ingredients;
  final List<String> steps;
  final int duration;
  final Complexcity complexcity;
  final Affordebility affordebility;
  final bool isGlutenFree;
  final bool isLactoseFree;
  final bool isVegen;
  final bool isVegetarin;

  MealsModel({
    required this.id,
    required this.category,
    required this.title,
    required this.imgURL,
    required this.ingredients,
    required this.steps,
    required this.duration,
    required this.complexcity,
    required this.affordebility,
    required this.isGlutenFree,
    required this.isLactoseFree,
    required this.isVegen,
    required this.isVegetarin,
  });
}
