import 'package:epicerie_app/model/cart_model.dart';
import 'package:flutter/material.dart';
import 'package:epicerie_app/Components/grocery_item_tile.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton( 
        onPressed: () {},
        backgroundColor: Colors.black,
        child: Icon(Icons.shopping_bag, color: Colors.white),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 48),
            //good morning
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text("Bonjour"),
            ),

            SizedBox(height: 10),

            //Let's order fresh items for you
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                "Commandez vos article frais ",
                style: TextStyle(
                  fontFamily: 'NotoSerif',
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            //Divider
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Divider(),
            ),

            SizedBox(height: 24),

            //Fresh items + grid
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text("arcticle frais", style: TextStyle(fontSize: 16)),
            ),

            Expanded(
              child: Consumer<CartModel>(
                builder: (context, cart, child) {
                  return GridView.builder(
                    itemCount: cart.ShopItems.length,
                    padding: EdgeInsets.all(12),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 1 / 1.3,
                    ),
                    itemBuilder: (context, i) {
                      return GroceryItemTitle(
                        itemName: cart.ShopItems[i][0],
                        itemPrice: cart.ShopItems[i][1],
                        itemPath: cart.ShopItems[i][2],
                        color: cart.ShopItems[i][3],
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
