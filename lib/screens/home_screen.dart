import 'package:flutter/material.dart';

import '../constants/app_constants.dart';
import '../notion_ui/screens/b01_screen.dart';
import '../notion_ui/screens/f01_screen.dart';

class HomeScreen extends StatelessWidget {
  final String role;

  const HomeScreen({
    super.key,
    required this.role,
  });

  @override
  Widget build(BuildContext context) {
    if (role == AppConstants.sellerRole) {
      return const F01Screen();
    }
    return const B01Screen();
  }
}
