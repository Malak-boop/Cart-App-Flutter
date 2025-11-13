
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/user_model.dart';
import '../provider/provider_logic.dart';

class CustomPage2 extends StatelessWidget {
  Product item;

  CustomPage2({super.key, required this.item});

  @override
  Widget build(BuildContext context) {

    return Card(
      elevation: 5,
      child: ListTile(
        title: Text(item.name),
        subtitle: Text(item.price.toStringAsFixed(1)),
        leading: Icon(item.icon),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              onPressed: () {
                context.read<ProviderLogic>().increment(item);
              },
              icon: Icon(Icons.add),
            ),
            Consumer<ProviderLogic>(
              builder: (context, value, child) =>
                 Text("${item.quantity}"),
            ),

            IconButton(
              onPressed: () {
                context.read<ProviderLogic>().decrement(item);
              },
              icon: Icon(Icons.remove),
            ),
          ],
        ),
      ),
    );

  }
}
