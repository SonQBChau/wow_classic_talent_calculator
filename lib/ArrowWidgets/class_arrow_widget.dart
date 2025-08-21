// Project Imports
import 'package:wow_classic_talent_calculator/ArrowWidgets/druid_arrow.dart';
import 'package:wow_classic_talent_calculator/ArrowWidgets/hunter_arrow.dart';
import 'package:wow_classic_talent_calculator/ArrowWidgets/mage_arrow.dart';
import 'package:wow_classic_talent_calculator/ArrowWidgets/paladin_arrow.dart';
import 'package:wow_classic_talent_calculator/ArrowWidgets/priest_arrow.dart';
import 'package:wow_classic_talent_calculator/ArrowWidgets/rogue_arrow.dart';
import 'package:wow_classic_talent_calculator/ArrowWidgets/shaman_arrow.dart';
import 'package:wow_classic_talent_calculator/ArrowWidgets/warlock_arrow.dart';
import 'package:wow_classic_talent_calculator/ArrowWidgets/warrior_arrow.dart';

getArrowClassByName(String className) {
  switch (className) {
    case 'warlock':
      return getWarlockArrowList();
    case 'druid':
      return getDruidArrowList();
    case 'hunter':
      return getHunterArrowList();
    case 'mage':
      return getMageArrowList();
    case 'paladin':
      return getPaladinArrowList();
    case 'priest':
      return getPriestArrowList();
    case 'rogue':
      return getRogueArrowList();
    case 'shaman':
      return getShamanArrowList();
    case 'warrior':
      return getWarriorArrowList();
    default:
      {
        return [[], [], []];
      }
  }
}
