import 'package:flutter/cupertino.dart';

class CustomBackground extends StatelessWidget {
  final Widget child;

  const CustomBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(child: Image.asset('assets/images/onboard_background.png', fit: BoxFit.fill)),
        child,
      ],
    );
  }
}
