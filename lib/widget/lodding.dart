import 'package:flutter/material.dart';

import '../app_theme.dart';
class Lodding extends StatelessWidget {
  const Lodding({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CircularProgressIndicator(
        color: AppTheme.primry,
      ),
    );
  }
}
