// Dart Imports
import 'dart:async' show Future;

// Flutter Imports
import 'package:flutter/material.dart';

// Package Imports
import 'package:provider/provider.dart';

// Project Imports
import 'package:wow_classic_talent_calculator/DetailScreen/detail_screen_content.dart';
import 'package:wow_classic_talent_calculator/provider/TalentProvider.dart';
import 'package:wow_classic_talent_calculator/model/talent.dart';

class DetailScreen extends StatelessWidget {
  final String className;
  final Color classColor;
  final Future<List<dynamic>> talentTrees;
  final List<List<Widget>> arrowTrees;

  DetailScreen({
    required this.className,
    required this.classColor,
    required this.talentTrees,
    required this.arrowTrees,
  });

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<dynamic>>(
      future: talentTrees,
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          final TalentTrees talentTreesObject = TalentTrees.fromJson(
            snapshot.data!,
          );
          return ChangeNotifierProvider<TalentProvider>(
            create: (_) => TalentProvider(talentTreesObject),
            child: DetailScreenContent(
              className: className,
              classColor: classColor,
              talentTrees: talentTreesObject,
              arrowTrees: arrowTrees,
            ),
          );
        } else if (snapshot.hasError) {
          return Text("${snapshot.error}");
        }
        return const Center(child: CircularProgressIndicator());
      },
    );
  }
}
