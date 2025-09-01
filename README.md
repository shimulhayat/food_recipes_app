# 🍲 Food Recipes App

A clean and simple Flutter app that displays a list of food recipes.  
It demonstrates **JSON parsing, data modeling, and UI rendering** using Flutter.

---

## ✨ Features
- Parse local JSON (`lib/data/recipes.json`)
- Convert JSON into a strongly typed `Recipe` model
- Display recipes in a **ListView** with title + description
- Tap a recipe to view its ingredients in a **bottom sheet**
- Lightweight, beginner-friendly project — perfect for learning Flutter basics

---

## 📂 Project Structure
```
lib/
 ├── main.dart
 ├── models/
 │    └── recipe.dart
 ├── data/
 │    └── recipes.json
 ├── screens/
 │    └── recipe_list_screen.dart
 └── widgets/
      └── recipe_tile.dart
```

---

## 🚀 Getting Started

1. Clone or download the project:
   ```bash
   git clone https://github.com/shimulhayat/food_recipes_app.git
   cd food_recipes_app
   ```

2. Get the Flutter dependencies:
   ```bash
   flutter pub get
   ```

3. Run the app:
   ```bash
   flutter run
   ```

---

## 📖 Example Data
Recipes are stored locally in `lib/data/recipes.json`.  
Example:
```json
{
  "title": "Pasta Carbonara",
  "description": "Creamy pasta dish with bacon and cheese.",
  "ingredients": ["spaghetti", "bacon", "egg", "cheese"]
}
```

---

## 👨‍💻 Author
👤 **Shimul Hayat**  
Flutter learner & Software Service Engineering professional  
📍 Dhaka, Bangladesh  

---

## 📝 License
This project is open-source and available under the MIT License.
