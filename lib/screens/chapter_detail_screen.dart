// lib/screens/chapter_detail_screen.dart

import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';
import '../models/chapter.dart';
import '../models/character.dart';
import '../data/app_data.dart';
import '../theme/app_theme.dart';
import '../widgets/character_tile.dart';
import 'character_detail_screen.dart';

class ChapterDetailScreen extends StatelessWidget {
  final Chapter chapter;

  const ChapterDetailScreen({super.key, required this.chapter});

  @override
  Widget build(BuildContext context) {
    final related = _getRelatedCharacters();
    final relatedLabel = _getRelatedLabel();

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            backgroundColor: AppColors.surface,
            iconTheme: const IconThemeData(color: AppColors.gold),
            title: Text(
              'Chapter ${chapter.id}',
              style: GoogleFonts.cinzel(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: AppColors.gold,
                letterSpacing: 1.0,
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  CachedNetworkImage(
                    imageUrl: chapter.image,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Shimmer.fromColors(
                      baseColor: AppColors.surface,
                      highlightColor: AppColors.surfaceCard,
                      child: Container(color: AppColors.surface),
                    ),
                    errorWidget: (context, url, error) => Container(
                      color: AppColors.surfaceCard,
                      child: const Center(
                        child: Icon(
                          Icons.auto_stories,
                          color: AppColors.gold,
                          size: 60,
                        ),
                      ),
                    ),
                  ),
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withValues(alpha: 0.2),
                            AppColors.background.withValues(alpha: 0.95),
                          ],
                          stops: const [0.3, 1.0],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Chapter label
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.gold,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      'CHAPTER ${chapter.id}',
                      style: GoogleFonts.cinzel(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppColors.background,
                        letterSpacing: 2.0,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Title
                  Text(
                    chapter.title,
                    style: GoogleFonts.cinzel(
                      fontSize: 31,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                      letterSpacing: 0.8,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(width: 50, height: 2, color: AppColors.gold),

                  const SizedBox(height: 24),

                  // Chapter content
                  Text(
                    chapter.content,
                    style: GoogleFonts.crimsonPro(
                      fontSize: 23,
                      color: AppColors.textPrimary,
                      height: 1.9,
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Navigation between chapters
                  _buildChapterNavigation(context),

                  const SizedBox(height: 32),

                  // Related characters
                  Row(
                    children: [
                      Container(width: 3, height: 18, color: AppColors.gold),
                      const SizedBox(width: 10),
                      Text(
                        relatedLabel,
                        style: GoogleFonts.cinzel(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppColors.gold,
                          letterSpacing: 2.5,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ),

          // Related characters list
          SliverList.builder(
            itemCount: related.length,
            itemBuilder: (context, index) {
              final character = related[index];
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

          const SliverToBoxAdapter(child: SizedBox(height: 32)),
        ],
      ),
    );
  }

  Faction? _focusFaction() {
    final lowerTitle = chapter.title.toLowerCase();
    if (lowerTitle.contains('shu')) {
      return Faction.shu;
    }
    if (lowerTitle.contains('wei')) {
      return Faction.wei;
    }
    if (lowerTitle.contains('wu')) {
      return Faction.wu;
    }
    if (lowerTitle.contains('luoyang')) {
      return Faction.others;
    }
    return null;
  }

  List<Character> _getRelatedCharacters() {
    final focusFaction = _focusFaction();
    if (focusFaction != null) {
      return AppData.getByFaction(focusFaction);
    }

    return [
      ...AppData.getByFaction(Faction.shu).take(2),
      ...AppData.getByFaction(Faction.wei).take(2),
      ...AppData.getByFaction(Faction.wu).take(2),
      ...AppData.getByFaction(Faction.others).take(2),
    ];
  }

  String _getRelatedLabel() {
    final focusFaction = _focusFaction();
    if (focusFaction == null) {
      return 'RELATED CHARACTERS - MULTI AREA';
    }
    switch (focusFaction) {
      case Faction.shu:
        return 'RELATED CHARACTERS - SHU AREA';
      case Faction.wei:
        return 'RELATED CHARACTERS - WEI AREA';
      case Faction.wu:
        return 'RELATED CHARACTERS - WU AREA';
      case Faction.others:
        return 'RELATED CHARACTERS - LUOYANG';
    }
  }

  Widget _buildChapterNavigation(BuildContext context) {
    final hasPrev = chapter.id > 1;
    final hasNext = chapter.id < AppData.chapters.length;

    return Row(
      children: [
        if (hasPrev)
          Expanded(
            child: TextButton.icon(
              onPressed: () {
                final prev = AppData.chapters[chapter.id - 2];
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ChapterDetailScreen(chapter: prev),
                  ),
                );
              },
              icon: const Icon(
                Icons.arrow_back,
                size: 16,
                color: AppColors.gold,
              ),
              label: Text(
                'Previous',
                style: GoogleFonts.cinzel(
                  fontSize: 16,
                  color: AppColors.gold,
                  letterSpacing: 1.0,
                ),
              ),
              style: TextButton.styleFrom(
                padding: const EdgeInsets.all(12),
                backgroundColor: AppColors.surfaceCard,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                  side: const BorderSide(color: AppColors.divider),
                ),
              ),
            ),
          ),
        if (hasPrev && hasNext) const SizedBox(width: 12),
        if (hasNext)
          Expanded(
            child: TextButton.icon(
              onPressed: () {
                final next = AppData.chapters[chapter.id];
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ChapterDetailScreen(chapter: next),
                  ),
                );
              },
              icon: const Icon(
                Icons.arrow_forward,
                size: 16,
                color: AppColors.gold,
              ),
              label: Text(
                'Next',
                style: GoogleFonts.cinzel(
                  fontSize: 16,
                  color: AppColors.gold,
                  letterSpacing: 1.0,
                ),
              ),
              style: TextButton.styleFrom(
                padding: const EdgeInsets.all(12),
                backgroundColor: AppColors.surfaceCard,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                  side: const BorderSide(color: AppColors.divider),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
