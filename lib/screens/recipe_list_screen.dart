import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/recipe.dart';
import '../widgets/recipe_tile.dart';

class RecipeListScreen extends StatefulWidget {
  const RecipeListScreen({super.key});

  @override
  State<RecipeListScreen> createState() => _RecipeListScreenState();
}

class _RecipeListScreenState extends State<RecipeListScreen> {
  late Future<List<Recipe>> _recipesFuture;

  Future<List<Recipe>> loadRecipes() async {
    // Load the JSON file from assets
    final String jsonString = await rootBundle.loadString('lib/data/recipes.json');
    final Map<String, dynamic> decoded = json.decode(jsonString);
    final List items = decoded['recipes'] ?? [];
    return items.map((e) => Recipe.fromJson(e)).toList();
  }

  @override
  void initState() {
    super.initState();
    _recipesFuture = loadRecipes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Food Recipes'),
      ),
      body: FutureBuilder<List<Recipe>>(
        future: _recipesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No recipes found.'));
          } else {
            final recipes = snapshot.data!;
            return ListView.separated(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: recipes.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, index) {
                return RecipeTile(recipe: recipes[index]);
              },
            );
          }
        },
      ),
    );
  }
}
