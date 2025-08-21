class TalentTrees {
  final List<TalentTree> specTrees;

  const TalentTrees({required this.specTrees});

  factory TalentTrees.fromJson(List<dynamic> parsedJson) {
    final specTrees = parsedJson
        .map((i) => TalentTree.fromJson(i as Map<String, dynamic>))
        .toList();
    return TalentTrees(specTrees: specTrees);
  }

  List<TalentTree> toJson() => specTrees;
}

class TalentTree {
  String name;
  String icon;
  String background;
  int points;
  Talents talents;

  TalentTree({
    required this.name,
    required this.icon,
    required this.background,
    required this.points,
    required this.talents,
  });

  factory TalentTree.fromJson(Map<String, dynamic> json) {
    return TalentTree(
      name: json['Name'] as String? ?? '',
      icon: json['Icon'] as String? ?? '',
      background: json['Background'] as String? ?? '',
      points: (json['Points'] as num?)?.toInt() ?? 0,
      talents: json['Talents'] != null
          ? Talents.fromJson(json['Talents'] as Map<String, dynamic>)
          : Talents(talent: []),
    );
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['Name'] = name;
    data['Icon'] = icon;
    data['Background'] = background;
    data['Points'] = points;
    data['Talents'] = talents.toJson();
    return data;
  }
}

class Talents {
  List<Talent> talent;

  Talents({required this.talent});

  factory Talents.fromJson(Map<String, dynamic> json) {
    final list =
        (json['Talent'] as List<dynamic>?)
            ?.map((v) => Talent.fromJson(v as Map<String, dynamic>))
            .toList() ??
        <Talent>[];
    return Talents(talent: list);
  }

  Map<String, dynamic> toJson() => {
    'Talent': talent.map((v) => v.toJson()).toList(),
  };
}

class Talent {
  String icon;
  String name;
  int points;
  String dependency;
  List<String> support;
  List<int> position;
  bool enable;
  int tier;
  Ranks ranks;

  Talent({
    required this.icon,
    required this.name,
    required this.points,
    required this.dependency,
    required this.support,
    required this.position,
    required this.enable,
    required this.tier,
    required this.ranks,
  });

  factory Talent.fromJson(Map<String, dynamic> json) {
    return Talent(
      icon: json['Icon'] as String? ?? '',
      name: json['Name'] as String? ?? '',
      points: (json['Points'] as num?)?.toInt() ?? 0,
      dependency: json['Dependency'] as String? ?? '',
      support:
          (json['Support'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          <String>[],
      position:
          (json['Position'] as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          <int>[0, 0],
      enable: json['Enable'] as bool? ?? false,
      tier: (json['Tier'] as num?)?.toInt() ?? 1,
      ranks: json['Ranks'] != null
          ? Ranks.fromJson(json['Ranks'] as Map<String, dynamic>)
          : Ranks(rank: [Rank(number: 1, description: '')]),
    );
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['Icon'] = icon;
    data['Name'] = name;
    data['Points'] = points;
    data['Dependency'] = dependency;
    data['Support'] = support;
    data['Position'] = position;
    data['Enable'] = enable;
    data['Tier'] = tier;
    data['Ranks'] = ranks.toJson();
    return data;
  }
}

class Ranks {
  List<Rank> rank;

  Ranks({required this.rank});

  factory Ranks.fromJson(Map<String, dynamic> json) {
    final list =
        (json['Rank'] as List<dynamic>?)
            ?.map((v) => Rank.fromJson(v as Map<String, dynamic>))
            .toList() ??
        <Rank>[];
    return Ranks(rank: list);
  }

  Map<String, dynamic> toJson() => {
    'Rank': rank.map((v) => v.toJson()).toList(),
  };
}

class Rank {
  int number;
  String description;

  Rank({required this.number, required this.description});

  factory Rank.fromJson(Map<String, dynamic> json) {
    return Rank(
      number: (json['Number'] as num?)?.toInt() ?? 1,
      description: json['Description'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'Number': number,
    'Description': description,
  };
}
