import 'package:material_ui/material_ui.dart';

class MyButton extends StatelessWidget {
  MyButton({super.key, required this.onTap, required this.child});

  void Function()? onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Theme.of(context).colorScheme.primary,
        ),
        padding: EdgeInsets.all(20),
        child: child,
      ),
    );
  }
}