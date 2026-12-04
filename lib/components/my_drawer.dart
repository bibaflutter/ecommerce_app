import 'package:ecommerce_app/components/my_list_tile.dart';
import 'package:material_ui/material_ui.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Theme.of(context).colorScheme.background,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              // drawer header logo
              DrawerHeader(
                child: Center(
                  child: Icon(
                    Icons.shopping_bag_outlined,
                    size: 72,
                    color: Theme.of(context).colorScheme.inversePrimary,
                  ),
                ),
              ),
              // shop tile
              MyListTile(
                text: 'Shop', 
                icon: Icons.home,
                onTap: () => Navigator.of(context).pop(),
              ),
              //cart tile
              MyListTile(
                text: 'Cart', 
                icon: Icons.shopping_cart,
                onTap: () {

                  Navigator.of(context).pushNamed('/cart_page');
                },
              ),
            ],
          ),
          //exit shop tile
              Padding(
                padding: const EdgeInsets.only(bottom: 25),
                child: MyListTile(
                  text: 'Exit', 
                  icon: Icons.exit_to_app,
                  onTap: () {
                    Navigator.of(context).pushNamed('/intro_page');
                  }
                ),
              ),
        ],
      ),
    );
  }
}