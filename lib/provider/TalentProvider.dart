// Flutter Imports
import 'package:flutter/foundation.dart';

// Project Imports
import 'package:wow_classic_talent_calculator/model/talent.dart';
import 'package:wow_classic_talent_calculator/provider/provider_setup.dart';

class TalentProvider extends ChangeNotifier {
  int _firstTalentTreePoints;
  int _secondTalentTreePoints;
  int _thirdTalentTreePoints;
  final TalentTrees talentTrees;

  TalentProvider(this.talentTrees)
    : _firstTalentTreePoints = talentTrees.specTrees[0].points,
      _secondTalentTreePoints = talentTrees.specTrees[1].points,
      _thirdTalentTreePoints = talentTrees.specTrees[2].points;

  int getTotalTalentPoints() =>
      9 +
      _firstTalentTreePoints +
      _secondTalentTreePoints +
      _thirdTalentTreePoints;

  int getTalentTreePoints(String talentTreeName) {
    if (talentTreeName == talentTrees.specTrees[0].name) {
      return _firstTalentTreePoints;
    } else if (talentTreeName == talentTrees.specTrees[1].name) {
      return _secondTalentTreePoints;
    } else if (talentTreeName == talentTrees.specTrees[2].name) {
      return _thirdTalentTreePoints;
    }
    return 0;
  }

  void increaseTreePoints(String talentTreeName) {
    if (talentTreeName == talentTrees.specTrees[0].name) {
      _firstTalentTreePoints++;
    } else if (talentTreeName == talentTrees.specTrees[1].name) {
      _secondTalentTreePoints++;
    } else if (talentTreeName == talentTrees.specTrees[2].name) {
      _thirdTalentTreePoints++;
    }
    notifyListeners();
  }

  void decreaseTreePoints(String talentTreeName) {
    if (talentTreeName == talentTrees.specTrees[0].name) {
      _firstTalentTreePoints--;
    } else if (talentTreeName == talentTrees.specTrees[1].name) {
      _secondTalentTreePoints--;
    } else if (talentTreeName == talentTrees.specTrees[2].name) {
      _thirdTalentTreePoints--;
    }
    notifyListeners();
  }

  void increaseTalentPoints(
    Talent talent,
    int currentRank,
    String talentTreeName,
  ) {
    final length = (isSwitched == true) ? 5 : 1;
    for (int i = 0; i < 5; i++) {
      if (talent.points < length && getTotalTalentPoints() < 60) {
        talent.points = talent.points + 1;
        increaseTreePoints(talentTreeName);
        updateTalentTree();
        notifyListeners();
      }
    }
  }

  void decreaseTalentPoints(
    Talent talent,
    int currentRank,
    String talentTreeName,
  ) {
    talent.points = currentRank - 1;
    decreaseTreePoints(talentTreeName);
    updateTalentTree();
    notifyListeners();
  }

  void updateTalentTree() {
    final specTrees = talentTrees.specTrees;
    for (int i = 0; i < specTrees.length; i++) {
      final specTreeName = specTrees[i].name;
      final talents = specTrees[i].talents.talent;
      for (int j = 0; j < talents.length; j++) {
        updateTalentEnable(talents[j], specTreeName);
      }
    }
  }

  void updateTalentEnable(Talent talent, String specTreeName) {
    final int currentPoints = getTalentTreePoints(specTreeName);
    final int tierPoints = talent.tier * 5 - 5;
    if (currentPoints >= tierPoints) {
      if (talent.dependency.isNotEmpty) {
        final dependencyTalent = findTalentByName(talent.dependency);
        if (dependencyTalent != null &&
            dependencyTalent.points == dependencyTalent.ranks.rank.length) {
          talent.enable = true;
        } else {
          talent.enable = false;
        }
      } else {
        talent.enable = true;
      }
    } else {
      talent.enable = false;
    }
  }

  List<Talent> findTalentTreeByName(String name) {
    final specTrees = talentTrees.specTrees;
    for (int i = 0; i < specTrees.length; i++) {
      if (specTrees[i].name == name) {
        return specTrees[i].talents.talent;
      }
    }
    return <Talent>[];
  }

  Talent? findTalentByName(String name) {
    final specTrees = talentTrees.specTrees;
    for (int i = 0; i < specTrees.length; i++) {
      final talents = specTrees[i].talents.talent;
      for (int j = 0; j < talents.length; j++) {
        if (talents[j].name == name) {
          return talents[j];
        }
      }
    }
    return null;
  }

  Talent? findHighestTierSpell(String specTreeName) {
    Talent? highestTierSpell;
    final specTrees = talentTrees.specTrees;
    for (int i = 0; i < specTrees.length; i++) {
      if (specTrees[i].name == specTreeName) {
        final talents = specTrees[i].talents.talent;
        for (int j = 0; j < talents.length; j++) {
          if (talents[j].points > 0) {
            if (highestTierSpell == null ||
                talents[j].tier > highestTierSpell.tier) {
              highestTierSpell = talents[j];
            }
          }
        }
        break;
      }
    }
    return highestTierSpell;
  }

  int findTierSum(int currentTier, String specTreeName) {
    int totalPoints = 0;
    final specTrees = talentTrees.specTrees;
    for (int i = 0; i < specTrees.length; i++) {
      if (specTrees[i].name == specTreeName) {
        final talents = specTrees[i].talents.talent;
        for (int j = 0; j < talents.length; j++) {
          if (talents[j].tier <= currentTier) {
            totalPoints += talents[j].points;
          }
        }
        break;
      }
    }
    return totalPoints;
  }
}
