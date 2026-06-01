import 'package:flutter/material.dart';
import 'package:app/core/utils/images.dart';

class AuthLogoHeader extends StatelessWidget {
  final double size;
  const AuthLogoHeader({super.key, this.size = 140});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Image.asset(AppImages.logo, height: size),
    );
  }
}
