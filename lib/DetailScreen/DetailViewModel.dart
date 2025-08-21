// Flutter Imports
import 'package:flutter/material.dart';

// Package Imports
import 'package:provider/provider.dart';

class DetailViewModel extends ChangeNotifier {
  Future<bool> login(BuildContext context, String userIdText) async {
    Provider.of<String>(context);
    // TODO: Implement login logic here
    return false;
  }
}
