import 'package:material_ui/material_ui.dart';

class MyListTile extends StatelessWidget {
  const MyListTile({super.key, required this.text, required this.icon, this.onTap});

  final String text;
  final IconData icon;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(
        icon,
      ),
      title: Text(text),
      onTap: onTap,
    );
  }
}