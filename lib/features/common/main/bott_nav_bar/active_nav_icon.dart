import 'package:flutter/cupertino.dart';

class ActiveNavIcon extends StatelessWidget {
  final String image;

  const ActiveNavIcon({
    super.key,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      image,
      width: 24,
      color: const Color(0xffFFC107),
    );
  }
}