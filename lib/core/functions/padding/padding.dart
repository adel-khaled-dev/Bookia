import 'package:flutter/material.dart';

class MyPadding extends StatelessWidget {
  const MyPadding({
    super.key,
    this.padding = const EdgeInsets.only(right: 22, left: 22, bottom: 22),
    required this.child,
  });
  final EdgeInsets padding;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(padding: padding, child: child);
  }
}
