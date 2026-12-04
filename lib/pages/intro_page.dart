import 'package:ecommerce_app/components/my_button.dart';
import 'package:ecommerce_app/pages/shop_page.dart';
import 'package:material_ui/material_ui.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //logo
            const Icon(
              Icons.shopping_bag,
              size: 72,
            ),
            const SizedBox(height: 25),

            //title
            const Text(
              'Minimal Shop',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),
            const SizedBox(height: 10),
            // subtitle
            Text(
              'Premium Quality Products',
              style: TextStyle(
                color: Theme.of(context).colorScheme.inversePrimary,
              ),
            ),
            const SizedBox(height: 25),
            //button
            MyButton(
              onTap: () {
                Navigator.of(context).pushNamed('/shop_page');
              }, 
              child: Icon(Icons.arrow_back)
            ),
          ],
        ),
      ),
    );
  }
}