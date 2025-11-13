import 'package:caerdddddd/models/user_model.dart';
import 'package:caerdddddd/screens/cart_items.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/provider_logic.dart';
import '../widgets/custom_card.dart';

class ProductItem extends StatelessWidget {
  ProductItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurpleAccent[200],
        centerTitle: true,
        title: Text(
          "Shopping Page",

          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: GridView.builder(
        itemCount: context
            .read<ProviderLogic>()
            .products
            .length,
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 200,
        ),
        itemBuilder: (context, index) {
          Product item = context
              .read<ProviderLogic>()
              .products[index];
          return CustomCard(productItem: item);
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => CartItems())
          );

        },
        child: Icon(Icons.shopping_cart),
      ),

    );

  }
}
