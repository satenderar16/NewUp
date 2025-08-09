
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';



class styleCupertino extends StatelessWidget {
  const styleCupertino({super.key,required this.child,this.bgColor=Colors.transparent,required this.onPressed});
  final VoidCallback? onPressed;
  final Color? bgColor;
  final Widget child;
  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    return CupertinoButton(
      padding: EdgeInsets.zero,
      sizeStyle: CupertinoButtonSize.medium,
      onPressed: onPressed,
      child: Card(
        elevation: 0,
        color: bgColor,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: colorScheme.surfaceContainerHighest),
          borderRadius: BorderRadius.circular(16),
        ),
        child: child,
      ),
    );
  }
}
