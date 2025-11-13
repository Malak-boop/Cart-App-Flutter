import 'package:caerdddddd/models/user_model.dart';
import 'package:caerdddddd/widgets/custom_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/provider_logic.dart';
import '../widgets/custom_page2.dart';

class CartItems extends StatelessWidget {
  const CartItems({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurpleAccent[200],
        centerTitle: true,
        title: Text(
          "Cart Page",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Expanded(
            child: Consumer<ProviderLogic>(
              builder: (context, value, child) => ListView.builder(
                itemCount: value.cartList.length,
                itemBuilder: (context, index) {
                  Product item = value.cartList[index];
                  return CustomPage2(item: item);
                },
              ),
            ),
          ),
          Container(
            width: double.infinity,
            child: Consumer<ProviderLogic>(
              builder: (context, value, child) => MaterialButton(
                elevation: 5,
                color: Colors.deepPurpleAccent[200],
                onPressed: () {},
                child: Text(
                  "Total: ${value.calculateTotal()}",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
