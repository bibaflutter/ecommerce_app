import 'package:ecommerce_app/components/my_button.dart';
import 'package:ecommerce_app/models/product.dart';
import 'package:ecommerce_app/models/shop.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  // remove from item cart method
  void removeItemFromCart (BuildContext context, Product product) {
    // show a dialog box to ask user to confirm to remove from cart
    showDialog(
      context: context, 
      builder: (context) => AlertDialog(
        content:  Text(
          'Remove this item from your cart?',
        ),
        actions: [
          // cancel button
          MaterialButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
            ),
          ),

          //yes button
          MaterialButton(
            onPressed: () {
              // pop dialof box
              Navigator.pop(context);

              // add to cart
              context.read<Shop>().removeItemFromCart(product);
            },
            child: Text(
              'Yes',
            ),
          ),
        ],
      ),
    );
  }

  // user pressed pay button

  void payButtonPressed(BuildContext context) {
    showDialog(
      context: context, 
      builder: (context) => AlertDialog(
        title: Text(
          'User wants to pay connect this button payment backend',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    //get access to cart
    final cart = context.watch<Shop>().cart;
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Theme.of(context).colorScheme.inversePrimary,
        centerTitle: true,
        title: Text(
          'Cart Page',
        ),
      ),
      body: Column(
        children: [
          // cart list
          Expanded(
            // cart list
            child: cart.isEmpty ? Center(
              child: Text(
                'Your cart is empty',
              ),
            ) : ListView.builder(
              itemCount: cart.length,
              itemBuilder: (context, index) {
                // get individual item in cart
                final item = cart[index];

                // return as a cart tile UI
                return ListTile(
                  title: Text(
                    item.name,
                  ),
                  subtitle: Text(
                    item.price.toStringAsFixed(2),
                  ),
                  trailing: IconButton(
                    onPressed: () => removeItemFromCart(context, item), 
                    icon: Icon(Icons.delete),
                  ),
                );
              }
            ),
          ),
          //pay button
          Padding(
            padding: const EdgeInsets.all(50),
            child: MyButton(
              onTap: () => payButtonPressed(context), 
              child: Text(
                'Pay Now',
              ),
            ),
          ),
        ],
      ),
    );
  }
}