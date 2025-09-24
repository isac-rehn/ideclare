import 'package:flutter/material.dart';

class TransparentBackground extends StatelessWidget {
  final Widget child;
  TransparentBackground({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black.withOpacity(0.5), // Black transparent background
      child: child,
    );
  }
}
