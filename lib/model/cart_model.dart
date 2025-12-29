import 'package:flutter/material.dart';

class CartModel extends ChangeNotifier {
  //List od itmes on sale
  final List ShopItems = [
    // [ ItemeName, itemPrice, ItemePath, color]
    ["Avocat", "250", "assets/images/Avocat.png", Color(0xFF4CAF50)],
    ["Banane", "40", "assets/images/Banane.png", Color(0xFFFFEB3B)],
    ["Boisson", "1000", "assets/images/Boisson.png", Color(0xFF7B1E1E)],
    ["Bonbon", "2000", "assets/images/Bonbon.png", Color(0xFFFFA726)],
    [
      "Brique",
      "500",
      "assets/images/Brique.png",
      const Color.fromARGB(255, 232, 107, 98),
    ],
    ["Chips", "1000", "assets/images/Chips.png", Colors.blue],
    ["ChipsB", "1000", "assets/images/ChipsB.png", Colors.blue],
    [
      "Eau",
      "100",
      "assets/images/Eau.png",
      const Color.fromARGB(255, 184, 214, 239),
    ],
    ["Jus", "500", "assets/images/Jus.png", Color(0xFFFFA726)],
    [
      "Lait",
      "400",
      "assets/images/Lait.png",
      Color.fromARGB(255, 128, 127, 127),
    ],
    ["Mague", "250", "assets/images/Mangue.png", Color(0xFFFFA726)],
    ["Poivron", "40", "assets/images/Poivron.png", Color(0xFF4CAF50)],
    ["Pomme", "150", "assets/images/Pomme.png", Color(0xFF8BC34A)],
    ["Poulet", "2500", "assets/images/Poulet.png", Color(0xFFFFCDD2)],
  ];
}
