// Flutter Imports
import 'package:flutter/material.dart';

// Package Imports
import 'package:shared_preferences/shared_preferences.dart';

// Project Imports
import 'package:wow_classic_talent_calculator/utils/colors.dart';
import 'package:wow_classic_talent_calculator/provider/provider_setup.dart';

class DrawerWidget extends StatefulWidget {
  @override
  _DrawerWidgetState createState() => _DrawerWidgetState();
}

class _DrawerWidgetState extends State<DrawerWidget> {
  bool? isSwitchedLocal;
  SharedPreferences? prefs;

  Future<void> loadSharedPreferences() async {
    prefs = await SharedPreferences.getInstance();
    final val = prefs!.getBool('maxIncreaseOnTap') ?? true;
    setState(() {
      isSwitchedLocal = val;
      isSwitched = val; // update global used in TalentProvider
    });
  }

  void handleOnSwitch(bool value) {
    setState(() {
      isSwitchedLocal = value;
      isSwitched = value;
    });
    prefs?.setBool('maxIncreaseOnTap', value);
  }

  Widget _buildSwitch() {
    if (isSwitchedLocal != null) {
      return Switch(
        value: isSwitchedLocal!,
        onChanged: handleOnSwitch,
        activeTrackColor: kColorSelectiveYellow.withOpacity(0.5),
        activeColor: kColorSelectiveYellow,
        inactiveThumbColor: kColorSelectiveYellow.withOpacity(0.5),
      );
    } else {
      return Container();
    }
  }

  @override
  void initState() {
    super.initState();
    loadSharedPreferences();
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      // Add a ListView to the drawer. This ensures the user can scroll
      // through the options in the drawer if there isn't enough vertical
      // space to fit everything.
      child: Container(
        color: kColorLightLicorice,
        padding: EdgeInsets.only(left: 20, right: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            SizedBox(height: 60),
            Text(
              'Settings',
              style: TextStyle(color: kColorSelectiveYellow, fontSize: 24),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Text(
                  'Max points on tap',
                  style: TextStyle(color: kColorSelectiveYellow, fontSize: 16),
                ),
                _buildSwitch(),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
