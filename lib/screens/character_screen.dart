// lib/screens/characters_screen.dart

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/app_data.dart';
import '../models/character.dart';
import '../theme/app_theme.dart';
import '../widgets/character_tile.dart';
import 'character_detail_screen.dart';

class CharactersScreen extends StatelessWidget {
  const CharactersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tabs = [
      const _FactionTab(label: 'ALL', faction: null, color: AppColors.gold),
      const _FactionTab(
        label: 'SHU 蜀',
        faction: Faction.shu,
        color: AppColors.shu,
      ),
      const _FactionTab(
        label: 'WEI 魏',
        faction: Faction.wei,
        color: AppColors.wei,
      ),
      const _FactionTab(
        label: 'WU 呉',
        faction: Faction.wu,
        color: AppColors.wu,
      ),
      const _FactionTab(
        label: 'OTHERS',
        faction: Faction.others,
        color: AppColors.others,
      ),
    ];

    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Characters'),
          bottom: TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            tabs: tabs
                .map(
                  (t) => Tab(
                    child: Text(
                      t.label,
                      style: GoogleFonts.cinzel(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1.0,
                      ),
                    ),
                  ),
                )
                .toList(),
            indicator: UnderlineTabIndicator(
              borderSide: const BorderSide(color: AppColors.gold, width: 2),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ),
        body: TabBarView(
          children:
              tabs.map((t) => _CharacterList(faction: t.faction)).toList(),
        ),
      ),
    );
  }
}

class _FactionTab {
  final String label;
  final Faction? faction;
  final Color color;

  const _FactionTab({
    required this.label,
    required this.faction,
    required this.color,
  });
}

class _CharacterList extends StatelessWidget {
  final Faction? faction;

  const _CharacterList({required this.faction});

  String _getEmblemUrl() {
    if (faction == null) {
      return '';
    }
    return AppData.worldEmblemByFaction(faction!);
  }

  @override
  Widget build(BuildContext context) {
    final characters =
        faction == null ? AppData.characters : AppData.getByFaction(faction!);

    return Container(
      decoration: BoxDecoration(
        image: faction != null
            ? DecorationImage(
                image: NetworkImage(_getEmblemUrl()),
                fit: BoxFit.contain,
                alignment: Alignment.center,
                opacity: 1,
              )
            : null,
        color: AppColors.background,
      ),
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: 12),
        itemCount: characters.length,
        separatorBuilder: (_, __) => const SizedBox(height: 0),
        itemBuilder: (context, index) {
          final character = characters[index];
          return CharacterTile(
            character: character,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => CharacterDetailScreen(character: character),
              ),
            ),
          );
        },
      ),
    );
  }
}
