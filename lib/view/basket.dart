import 'package:flutter/material.dart';
import 'package:week2_if5a/controller/recipeController.dart';
import 'package:week2_if5a/models/recipe.dart';
import 'package:week2_if5a/view/widgets/recipe_card.dart';

class BasketScreen extends StatelessWidget {
  final RecipeController recipeController;
  const BasketScreen({Key? key, required this.recipeController}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<Recipe> recipes = recipeController.getAllRecipes();

    return Scaffold(
      appBar: AppBar(title: const Text('My Basket')),
      body: ListView.builder(
        itemCount: recipes.length,
        itemBuilder: (context, index) {
          final recipe = recipes[index];
          return RecipeCard(recipe: recipe);
        },
      ),
    );
  }
}