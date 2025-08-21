// Flutter Imports
import 'package:flutter/material.dart';

// Package Imports
import 'package:provider/provider.dart';

// Project Imports
import 'package:wow_classic_talent_calculator/model/talent.dart';
import 'package:wow_classic_talent_calculator/provider/TalentProvider.dart';
import 'package:wow_classic_talent_calculator/utils/size_config.dart';

class SpellWidget extends StatefulWidget {
  final Talent talent;
  final String talentTreeName;

  const SpellWidget({
    required this.talent,
    required this.talentTreeName,
    Key? key,
  }) : super(key: key);

  @override
  _SpellWidgetState createState() => _SpellWidgetState();
}

class _SpellWidgetState extends State<SpellWidget> {
  final key = GlobalKey<TooltipState>();
  late TalentProvider talentProvider;
  int maxRank = 0;
  int currentRank = 0;
  String spellName = '';
  String imgLocation = '';

  // show spell tooltip description on long press
  void _showDescription() {
    key.currentState?.ensureTooltipVisible();
  }

  String _getDescription() {
    final ranks = widget.talent.ranks.rank;
    final idx = (currentRank - 1) < 0 ? 0 : (currentRank - 1);
    if (ranks.isEmpty) return widget.talent.name;
    final r = ranks[idx.clamp(0, ranks.length - 1)];
    if (currentRank <= 0) {
      return '${widget.talent.name}: ${r.description}';
    }
    return 'Rank ${r.number}: ${r.description}';
  }

  // onTap, increase spell rank if it's not max and not over 60
  void _increaseRank() {
    talentProvider.increaseTalentPoints(
      widget.talent,
      currentRank,
      widget.talentTreeName,
    );
  }

  bool _checkSpellCanDecrease() {
    // rules if can decrease:
    // 1. currentRank > 0
    // 2. has no talent dependency
    // 3. retain enough points for higher tier spell

    // 1. if currentRank is 0, then cannot decrease
    if (currentRank <= 0) {
      return false;
    }
    // 2. if this talent has support spell, check if that support one is selected
    // if yes, cannot decrease
    for (final supportSpell in widget.talent.support) {
      final dependencyTalent = talentProvider.findTalentByName(supportSpell);
      if (dependencyTalent != null && dependencyTalent.points > 0) {
        return false;
      }
    }

    // for decrease middle tree spell, we need to:
    // check widget talent spell tier,
    // then check total points in that tier
    // if have enough points, let decrease
    final currentTier = widget.talent.tier;
    final highestTalent = talentProvider.findHighestTierSpell(
      widget.talentTreeName,
    );
    final highestTier = highestTalent?.tier ?? currentTier;

    // if the decrease spell is not the highest tier
    if (currentTier < highestTier) {
      // then check for current tier, if enough points in the current tier to decrease
      final requiredCurrentTierPoints = currentTier * 5;
      final currentTierPoints = talentProvider.findTierSum(
        currentTier,
        widget.talentTreeName,
      );
      if (requiredCurrentTierPoints >= currentTierPoints) return false;

      // check for highest required points
      final requiredNextTopTierPoints = (highestTier - 1) * 5;
      final nextTopTierPoints = talentProvider.findTierSum(
        highestTier - 1,
        widget.talentTreeName,
      );
      if (requiredNextTopTierPoints >= nextTopTierPoints) return false;
    }
    return true;
  }

  void _decreaseRank() {
    if (_checkSpellCanDecrease()) {
      talentProvider.decreaseTalentPoints(
        widget.talent,
        currentRank,
        widget.talentTreeName,
      );
    } // else show toast to let user know cannot decrease
  }

  // check if spell talent is enable or not
  // disable Tap action if grey out
  _buildSpellWidget() {
    if (widget.talent.enable) {
      return Material(
        color: Colors.transparent,
        child: Ink.image(
          image: AssetImage(imgLocation),
          fit: BoxFit.cover,
          child: InkWell(
            onTap: () => _increaseRank(),
            onDoubleTap: () => _decreaseRank(),
            onLongPress: () => _showDescription(),
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );
    } else {
      return Material(
        color: Colors.transparent,
        child: Container(
          foregroundDecoration: BoxDecoration(
            color: Colors.grey,
            backgroundBlendMode: BlendMode.saturation,
            borderRadius: BorderRadius.circular(
              14,
            ), // icon curve border magic number
          ),
          child: Ink.image(
            image: AssetImage(imgLocation),
            fit: BoxFit.cover,
            child: InkWell(
              onLongPress: () => _showDescription(),
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    talentProvider = Provider.of<TalentProvider>(context);
    maxRank = widget.talent.ranks.rank.length;
    currentRank = widget.talent.points;
    spellName = widget.talent.icon.toLowerCase();
    imgLocation = 'assets/Icons/$spellName.png';
    // print(widget.talent.points);

    return Container(
      width: SizeConfig.cellSize,
      height: SizeConfig.cellSize,
      padding: EdgeInsets.all(10),
      child: Stack(
        children: <Widget>[
          Tooltip(
            key: key,
            verticalOffset: -32,
            padding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
            message: _getDescription(),
          ),
          Align(
            alignment: Alignment.center,
            child: _buildSpellWidget(), //spell icon
          ),
          Align(
            // spell rank
            alignment: Alignment.bottomRight,
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 2, horizontal: 3),
              decoration: BoxDecoration(
                color: Colors.black87,
                borderRadius: BorderRadius.circular(3),
              ),
              child: Text(
                '${widget.talent.points}/$maxRank',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
