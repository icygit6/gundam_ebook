// lib/data/app_data.dart

import '../models/character.dart';
import '../models/chapter.dart';

class AppData {
  static const String soketsudenLogo =
      'https://sd-gundam-world.net/soketsuden/jp/series/sangoku-soketsuden/logo_sdw-soketsuden.png';

  static const String homeHeroImage = soketsudenLogo;

  static const Map<Faction, String> worldEmblems = {
    Faction.shu:
        'https://sd-gundam-world.net/soketsuden/jp/series/sangoku-soketsuden/img_world_emblem_shu.png',
    Faction.wei:
        'https://sd-gundam-world.net/soketsuden/jp/series/sangoku-soketsuden/img_world_emblem_wei.png',
    Faction.wu:
        'https://sd-gundam-world.net/soketsuden/jp/series/sangoku-soketsuden/img_world_emblem_wu.png',
    Faction.others:
        'https://sd-gundam-world.net/soketsuden/jp/series/sangoku-soketsuden/img_emblem_others_hover.png',
  };

  static const Map<Faction, String> factionEmblems = {
    Faction.shu:
        'https://sd-gundam-world.net/soketsuden/jp/series/sangoku-soketsuden/img_emblem_shu_hover.png',
    Faction.wei:
        'https://sd-gundam-world.net/soketsuden/jp/series/sangoku-soketsuden/img_emblem_wei_hover.png',
    Faction.wu:
        'https://sd-gundam-world.net/soketsuden/jp/series/sangoku-soketsuden/img_emblem_wu_hover.png',
    Faction.others:
        'https://sd-gundam-world.net/soketsuden/jp/series/sangoku-soketsuden/img_emblem_others_hover.png',
  };

  static const List<Character> characters = [
    // --- SHU ---
    Character(
      id: 'liu-bei',
      name: 'Liu Bei Unicorn Gundam',
      model: 'Unicorn Gundam',
      faction: Faction.shu,
      description:
          'A justice-driven fighter from Shu Area and a core member of the Dragons Watch militia that protects civilians from BUG attacks.',
      image:
          'https://sd-gundam-world.net/soketsuden/jp/series/sangoku-soketsuden/characters/shu/img_chara_list_shu_01.png',
    ),
    Character(
      id: 'guan-yu',
      name: 'Guan Yu Nu Gundam',
      model: 'Nu Gundam',
      faction: Faction.shu,
      description:
          'A disciplined Shu warrior known for unwavering honor and heavy reach attacks that can control the front line.',
      image:
          'https://sd-gundam-world.net/soketsuden/jp/series/sangoku-soketsuden/characters/shu/img_chara_list_shu_02.png',
    ),
    Character(
      id: 'zhang-fei',
      name: 'Zhang Fei God Gundam',
      model: 'God Gundam',
      faction: Faction.shu,
      description:
          'A hot-blooded powerhouse whose close-range pressure and fearless spirit make him one of Shu\'s strongest brawlers.',
      image:
          'https://sd-gundam-world.net/soketsuden/jp/series/sangoku-soketsuden/characters/shu/img_chara_list_shu_03.png',
    ),
    Character(
      id: 'zhao-yun',
      name: 'Zhao Yun 00 Gundam',
      model: '00 Gundam',
      faction: Faction.shu,
      description:
          'A high-mobility lancer from Dragons Watch, recognized for precise spear techniques and advanced bike control.',
      image:
          'https://sd-gundam-world.net/soketsuden/jp/series/sangoku-soketsuden/characters/shu/img_chara_list_shu_04.png',
    ),
    Character(
      id: 'ma-chao',
      name: 'Ma Chao Gundam Barbatos',
      model: 'Gundam Barbatos',
      faction: Faction.shu,
      description:
          'A fast assault specialist whose aggressive style and sudden charges strengthen Shu\'s frontline breakthroughs.',
      image:
          'https://sd-gundam-world.net/soketsuden/jp/series/sangoku-soketsuden/characters/shu/img_chara_list_shu_05.png',
    ),
    Character(
      id: 'wu-sheng-guan-yu',
      name: 'Wu Sheng Guan Yu Yun Chang Nu Gundam',
      model: 'Nu Gundam (Awakened Form)',
      faction: Faction.shu,
      description:
          'The evolved state of Guan Yu. He wields an enlarged high-output blade to sweep enemies from beyond normal melee range.',
      image:
          'https://sd-gundam-world.net/soketsuden/jp/series/sangoku-soketsuden/characters/shu/img_chara_list_shu_13.png',
    ),
    // --- WEI ---
    Character(
      id: 'cao-cao',
      name: 'Cao Cao Wing Gundam',
      model: 'Wing Gundam EW',
      faction: Faction.wei,
      description:
          'The young CEO of Blue Wing Corporation and ruler of Wei Area. Strategic, composed, and focused on resource control.',
      image:
          'https://sd-gundam-world.net/soketsuden/jp/series/sangoku-soketsuden/characters/wei/img_chara_list_wei_01.png',
    ),
    Character(
      id: 'zhang-he',
      name: 'Zhang He Altron Gundam',
      model: 'Altron Gundam',
      faction: Faction.wei,
      description:
          'A distinctive Wei commander known for flexible attack patterns and loyal execution of Cao Cao\'s battlefield plans.',
      image:
          'https://sd-gundam-world.net/soketsuden/jp/series/sangoku-soketsuden/characters/wei/img_chara_list_wei_03.png',
    ),
    Character(
      id: 'xiahou-dun',
      name: 'Xiahou Dun Tallgeese III',
      model: 'Tallgeese III',
      faction: Faction.wei,
      description:
          'A powerful frontline officer and close ally to Cao Cao, famous for direct engagements and command presence.',
      image:
          'https://sd-gundam-world.net/soketsuden/jp/series/sangoku-soketsuden/characters/wei/img_chara_list_wei_04.png',
    ),
    Character(
      id: 'xiahou-yuan',
      name: 'Xiahou Yuan Tallgeese',
      model: 'Tallgeese',
      faction: Faction.wei,
      description:
          'A rapid-response fighter in Wei ranks who specializes in pressure tactics and coordinated support attacks.',
      image:
          'https://sd-gundam-world.net/soketsuden/jp/series/sangoku-soketsuden/characters/wei/img_chara_list_wei_05.png',
    ),
    Character(
      id: 'zhang-liao',
      name: 'Zhang Liao Sazabi',
      model: 'Sazabi',
      faction: Faction.wei,
      description:
          'A veteran warrior recruited into Wei command, respected for battlefield discipline and decisive counterattacks.',
      image:
          'https://sd-gundam-world.net/soketsuden/jp/series/sangoku-soketsuden/characters/wei/img_chara_list_wei_06.png',
    ),
    // --- WU ---
    Character(
      id: 'sun-jian',
      name: 'Sun Jian Astray Gundam',
      model: 'Gundam Astray Gold Frame',
      faction: Faction.wu,
      description:
          'Leader of the Red Tiger distribution guild in Wu Area. He balances commerce, security, and military strength.',
      image:
          'https://sd-gundam-world.net/soketsuden/jp/series/sangoku-soketsuden/characters/wu/img_chara_list_wu_01.png',
    ),
    Character(
      id: 'sun-quan',
      name: 'Sun Quan Astray Gundam',
      model: 'Gundam Astray',
      faction: Faction.wu,
      description:
          'A key Wu successor who combines calm judgment with explosive combat output when the battle turns critical.',
      image:
          'https://sd-gundam-world.net/soketsuden/jp/series/sangoku-soketsuden/characters/wu/img_chara_list_wu_02.png',
    ),
    Character(
      id: 'sun-ce',
      name: 'Sun Ce Astray',
      model: 'Astray',
      faction: Faction.wu,
      description:
          'The aggressive spearhead of Wu forces, famous for momentum-driven assaults and fearless leadership.',
      image:
          'https://sd-gundam-world.net/soketsuden/jp/series/sangoku-soketsuden/characters/wu/img_chara_list_wu_04.png',
    ),
    Character(
      id: 'taishi-ci',
      name: 'Taishi Ci Duel Gundam',
      model: 'Duel Gundam',
      faction: Faction.wu,
      description:
          'A heavy hitter in Wu ranks who provides dependable mid-line pressure with balanced offense and defense.',
      image:
          'https://sd-gundam-world.net/soketsuden/jp/series/sangoku-soketsuden/characters/wu/img_chara_list_wu_05.png',
    ),
    Character(
      id: 'sun-shangxiang',
      name: 'Sun Shangxiang Strike Rouge',
      model: 'Strike Rouge',
      faction: Faction.wu,
      description:
          'A fast and athletic Wu pilot with agile movement and sharp close-quarters reflexes.',
      image:
          'https://sd-gundam-world.net/soketsuden/jp/series/sangoku-soketsuden/characters/wu/img_chara_list_wu_06.png',
    ),
    // --- OTHERS ---
    Character(
      id: 'dong-zhuo',
      name: 'Dong Zhuo Providence Gundam',
      model: 'Providence Gundam',
      faction: Faction.others,
      description:
          'The current ruler of Luoyang, governing through tyranny while hoarding Trinity energy and luxury.',
      image:
          'https://sd-gundam-world.net/soketsuden/jp/series/sangoku-soketsuden/characters/others/img_chara_list_others_01.png',
    ),
    Character(
      id: 'lu-bu',
      name: 'Lu Bu Sinanju',
      model: 'Sinanju',
      faction: Faction.others,
      description:
          'A devastating solo combatant whose only true priority is testing strength against worthy opponents.',
      image:
          'https://sd-gundam-world.net/soketsuden/jp/series/sangoku-soketsuden/characters/others/img_chara_list_others_02.png',
    ),
    Character(
      id: 'diao-chan',
      name: 'Diao Chan Kshatriya',
      model: 'Kshatriya',
      faction: Faction.others,
      description:
          'A mobile mercenary allied with Lu Bu, combining elegance with high combat awareness.',
      image:
          'https://sd-gundam-world.net/soketsuden/jp/series/sangoku-soketsuden/characters/others/img_chara_list_others_03.png',
    ),
    Character(
      id: 'trinity-bike',
      name: 'Trinity Bike',
      model: 'Support Vehicle',
      faction: Faction.others,
      description:
          'A fast tactical vehicle used across multiple fronts for transport, pursuit, and rapid deployment.',
      image:
          'https://sd-gundam-world.net/soketsuden/jp/series/sangoku-soketsuden/characters/others/img_chara_list_others_04_jp.png',
    ),
    Character(
      id: 'bug-troops',
      name: 'BUG and Troop Unit',
      model: 'Corrupted Unit Formation',
      faction: Faction.others,
      description:
          'Mass enemy formations linked to BUG outbreaks and frequently deployed around unstable regions.',
      image:
          'https://sd-gundam-world.net/soketsuden/jp/series/sangoku-soketsuden/characters/others/img_chara_list_others_05.png',
    ),
  ];

  static const List<Chapter> chapters = [
    Chapter(
      id: 1,
      title: 'Shu Area: Dragons Watch',
      content:
          'Shu Area remains relatively peaceful because Dragons Watch protects settlements from BUG assaults. Liu Bei and his allies stand at the center of this defense network.',
      image:
          'https://sd-gundam-world.net/soketsuden/jp/series/sangoku-soketsuden/characters/shu/img_chara_list_shu_01.png',
    ),
    Chapter(
      id: 2,
      title: 'Wei Area: Blue Wing Command',
      content:
          'Wei Area is ruled by the Blue Wing Corporation and holds the strongest Trinity reserves among major regions. Cao Cao drives policy and war planning with cold precision.',
      image:
          'https://sd-gundam-world.net/soketsuden/jp/series/sangoku-soketsuden/characters/wei/img_chara_list_wei_01.png',
    ),
    Chapter(
      id: 3,
      title: 'Wu Area: Red Tiger Guild',
      content:
          'Wu Area operates from the Red Tiger trade guild and fights daily to protect commerce routes from BUG disruptions. Sun Jian and his heirs keep this moving fortress alive.',
      image:
          'https://sd-gundam-world.net/soketsuden/jp/series/sangoku-soketsuden/characters/wu/img_chara_list_wu_01.png',
    ),
    Chapter(
      id: 4,
      title: 'Luoyang Under Dong Zhuo',
      content:
          'Luoyang controls vast energy resources but remains under a harsh regime. Dong Zhuo secures himself behind force while elite fighters and BUG units enforce order.',
      image:
          'https://sd-gundam-world.net/soketsuden/jp/series/sangoku-soketsuden/characters/others/img_chara_list_others_01.png',
    ),
    Chapter(
      id: 5,
      title: 'Three Powers, One Battlefield',
      content:
          'Shu, Wei, Wu, and the Luoyang forces collide across shifting alliances. Each faction fights for survival, legitimacy, and control of the world\'s remaining power.',
      image:
          'https://sd-gundam-world.net/soketsuden/jp/series/sangoku-soketsuden/characters/shu/img_chara_list_shu_13.png',
    ),
  ];

  static final List<String> galleryImages = _buildGalleryImages();

  static List<String> _buildGalleryImages() {
    final allImages = <String>{
      soketsudenLogo,
      ...worldEmblems.values,
      ...factionEmblems.values,
      ...characters.map((character) => character.image),
      ...chapters.map((chapter) => chapter.image),
    };
    return List<String>.unmodifiable(allImages);
  }

  static String worldEmblemByFaction(Faction faction) => worldEmblems[faction]!;

  static String factionEmblemByFaction(Faction faction) =>
      factionEmblems[faction]!;

  static List<Character> getByFaction(Faction faction) =>
      characters.where((c) => c.faction == faction).toList();
}
