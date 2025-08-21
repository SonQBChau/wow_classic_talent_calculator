// Package Imports
import 'package:provider/single_child_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

List<SingleChildWidget> providers = [
  ...independentServices,
  ...dependentServices,
  ...uiConsumableProviders,
];

List<SingleChildWidget> independentServices = [];

Future<void> getSharedPreferences() async {
  // No-op in this setup. Use Drawer to load and mutate the global.
}

List<SingleChildWidget> dependentServices = [];

List<SingleChildWidget> uiConsumableProviders = [];

// Global toggle used by TalentProvider.increaseTalentPoints
bool isSwitched = true;

SharedPreferences? prefs;
Future<void> loadSharedPreferences() async {
  prefs = await SharedPreferences.getInstance();
  final val = prefs!.getBool('maxIncreaseOnTap') ?? true;
  isSwitched = val;
}
