import 'package:flutter/material.dart';
import 'package:epicerie_app/Pages/home_page.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          //logo
          Padding(
            padding: const EdgeInsets.only(
              left: 80,
              bottom: 0,
              top: 110,
              right: 80,
            ),
            child: Image.asset("assets/images/logo.png"),
          ),

          //we deliver groceries at your doorsstep
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Text(
              "on vous livre vos panier jusqu'a votre porte",
              textAlign: TextAlign.center,

              style: TextStyle(
                fontFamily: 'NotoSerif',
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 10),

          //fresh items everyday
          Text(
            "articles frais tous les jours",
            style: TextStyle(
              color: Colors.grey,
              fontSize: 18,
              fontFamily: 'NotoSerif',
            ),
          ),

          const Spacer(),

          //get stated button
          InkWell(
            onTap: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute<void>(builder: (context) => HomePage()));
            },
            child: Container(
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 6, 146, 11),
                borderRadius: BorderRadius.circular(40),
              ),
              padding: EdgeInsets.all(20),
              child: Text("Get Started", style: TextStyle(color: Colors.white)),
            ),
          ),
          const Spacer(),
        ],
      ),
    );
  }
}
