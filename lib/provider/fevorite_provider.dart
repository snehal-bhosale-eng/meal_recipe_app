import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meal_recipe_app/models/meals_model.dart';

class FavoritMealNotifier extends StateNotifier<List<MealsModel>>{
  FavoritMealNotifier():super([]);
  bool toggleMealFavStatus(MealsModel meal){
    bool mealIsFav=state.contains(meal);
    if(mealIsFav){
      state=state.where((m)=> m.id !=meal.id).toList();
      return false;

    }
    else{
      state=[...state , meal];
      return true;
    }
  }
}
final favoriteMealProvider =StateNotifierProvider<FavoritMealNotifier, List<MealsModel>>((ref){
  return FavoritMealNotifier();
});

