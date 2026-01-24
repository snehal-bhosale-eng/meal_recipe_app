import 'package:flutter/material.dart';
import 'package:meal_recipe_app/screens/category_screen.dart';
import 'package:meal_recipe_app/screens/fevorite_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => HomeScreenStates();
}

class HomeScreenStates extends State<HomeScreen> {
  final List<Widget> _screens=[ CategoryScreen(), FevouriteScreen() ];
  int _selectedINdex=0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedINdex],
      bottomNavigationBar: BottomNavigationBar(
        onTap: (index) {
          setState(() {
            _selectedINdex=index;
          });
        },
        backgroundColor: Theme.of(context). scaffoldBackgroundColor,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white,
        items: [
          BottomNavigationBarItem(
            
            icon: Icon(Icons.category_rounded),
            label: "Category",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: "Likes",
          ),
        ],
        currentIndex: _selectedINdex,
      ),
    );
  }
}
