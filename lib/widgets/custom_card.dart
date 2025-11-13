

import 'package:caerdddddd/models/user_model.dart';
import 'package:caerdddddd/provider/provider_logic.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CustomCard extends StatelessWidget {
  Product productItem;

 CustomCard({super.key, required this.productItem});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(productItem.icon, size: 30, color: Colors.deepPurpleAccent[200]),
          SizedBox(height: 20),
          Text(productItem.name, style: TextStyle(fontWeight: FontWeight.bold)),
          // SizedBox(height: 10,),
          Text(productItem.price.toStringAsFixed(1)),
          SizedBox(height: 10),
          Consumer<ProviderLogic>(
            builder: (context, value, child) =>
             ElevatedButton(
              onPressed: () {
                if(productItem.added==true)
                  {
                   value.removefromList(productItem);
                  }
                else
                  {
                    value.addToList(productItem);
                  }
              },
              child: Text(
                productItem.added ? "Added ✓" : "Add To Card",
                style: TextStyle(color: Colors.white),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: productItem.added
                    ? Colors.red
                    : Colors.deepPurpleAccent,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
