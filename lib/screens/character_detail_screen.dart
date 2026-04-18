// lib/screens/character_detail_screen.dart

import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';

import '../models/character.dart';
import '../providers/character_theme_provider.dart';
import '../theme/character_dynamic_theme.dart';
import '../theme/ui_spacing.dart';
import '../widgets/faction_badge.dart';
import '../widgets/radar_stats_chart.dart';

class CharacterDetailScreen extends ConsumerWidget {
  final Character character;

  const CharacterDetailScreen({super.key, required this.character});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final visual = ref.watch(characterThemeProvider(character));
    final powers = _buildPowers(character);
    final stats = _buildStats(character);
    final homeWorld = _buildHomeWorld(character);

    return Scaffold(
      extendBody: true,
      backgroundColor: Colors.black,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton.extended(
        elevation: 6,
        backgroundColor: visual.fabBackground,
        foregroundColor: visual.fabForeground,
        onPressed: () {
          _showGlassDetails(
            context,
            visual,
            title: 'BATTLE STATS',
            child: RadarStatsChart(
              stats: stats,
              lineColor: visual.accent,
              fillColor: visual.accent.withValues(alpha: 0.24),
              gridColor: visual.cardBorder,
              labelColor: Colors.white,
            ),
          );
        },
        icon: const Icon(Icons.bolt_rounded),
        label: Text(
          'BATTLE STATS',
          style: GoogleFonts.orbitron(
            fontWeight: FontWeight.w700,
            letterSpacing: 1.1,
          ),
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        height: 78,
        color: visual.bottomBar,
        padding: const EdgeInsets.symmetric(horizontal: UiSpace.xl),
        child: Row(
          children: [
            Icon(Icons.public_rounded, color: visual.accent, size: 20),
            const SizedBox(width: UiSpace.sm),
            Expanded(
              child: Text(
                homeWorld,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ),
            Text(
              character.factionName.toUpperCase(),
              style: GoogleFonts.orbitron(
                color: visual.accent,
                fontSize: 12,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.0,
              ),
            ),
          ],
        ),
      ),
      body: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: visual.backgroundGradient,
          ),
        ),
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: 420,
              pinned: true,
              backgroundColor: Colors.black,
              iconTheme: const IconThemeData(color: Colors.white),
              title: Text(
                character.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.orbitron(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.9,
                ),
              ),
              flexibleSpace: FlexibleSpaceBar(
                background: Stack(
                  fit: StackFit.expand,
                  children: [
                    Hero(
                      tag: character.heroTag,
                      child: CachedNetworkImage(
                        imageUrl: character.image,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Shimmer.fromColors(
                          baseColor: Colors.black,
                          highlightColor: Colors.white10,
                          child: const ColoredBox(color: Colors.black),
                        ),
                        errorWidget: (context, url, error) => const ColoredBox(
                          color: Colors.black,
                          child: Center(
                            child: Icon(
                              Icons.person,
                              color: Colors.white,
                              size: 70,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned.fill(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                            colors: [
                              Colors.black.withValues(alpha: 0.92),
                              Colors.black.withValues(alpha: 0.55),
                              Colors.transparent,
                            ],
                            stops: const [0.0, 0.38, 1.0],
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: UiSpace.xl,
                      right: UiSpace.xl,
                      bottom: UiSpace.xxl,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          FactionBadge(faction: character.factionName),
                          const SizedBox(height: UiSpace.sm),
                          Text(
                            character.name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.orbitron(
                              color: Colors.white,
                              fontSize: 30,
                              fontWeight: FontWeight.w800,
                              height: 1.1,
                              letterSpacing: 1.0,
                            ),
                          ),
                          const SizedBox(height: UiSpace.xs),
                          Text(
                            character.model,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.inter(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                  UiSpace.xl, UiSpace.lg, UiSpace.xl, 120),
              sliver: SliverList.list(
                children: [
                  Text(
                    'TACTICAL PROFILE',
                    style: GoogleFonts.orbitron(
                      fontSize: 15,
                      color: visual.accent,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: UiSpace.md),
                  _DetailCard(
                    title: 'POWERS',
                    icon: Icons.flash_on_rounded,
                    visual: visual,
                    onTap: () {
                      _showGlassDetails(
                        context,
                        visual,
                        title: 'POWERS',
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            for (final power in powers)
                              Padding(
                                padding:
                                    const EdgeInsets.only(bottom: UiSpace.sm),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Icon(
                                      Icons.adjust_rounded,
                                      color: visual.accent,
                                      size: 15,
                                    ),
                                    const SizedBox(width: UiSpace.sm),
                                    Expanded(
                                      child: Text(
                                        power,
                                        style: GoogleFonts.inter(
                                          color: Colors.white,
                                          fontSize: 15,
                                          height: 1.35,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      );
                    },
                    child: Wrap(
                      spacing: UiSpace.sm,
                      runSpacing: UiSpace.sm,
                      children: [
                        for (final power in powers.take(3))
                          Container(
                            padding: UiSpace.chip,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(999),
                              border: Border.all(color: visual.cardBorder),
                            ),
                            child: Text(
                              power,
                              style: GoogleFonts.inter(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: UiSpace.lg),
                  _DetailCard(
                    title: 'HOME WORLD',
                    icon: Icons.public_rounded,
                    visual: visual,
                    onTap: () {
                      _showGlassDetails(
                        context,
                        visual,
                        title: 'HOME WORLD',
                        child: Text(
                          homeWorld,
                          style: GoogleFonts.inter(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            height: 1.4,
                          ),
                        ),
                      );
                    },
                    child: Text(
                      homeWorld,
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 15,
                        height: 1.35,
                      ),
                    ),
                  ),
                  const SizedBox(height: UiSpace.lg),
                  _DetailCard(
                    title: 'HISTORY',
                    icon: Icons.menu_book_rounded,
                    visual: visual,
                    onTap: () {
                      _showGlassDetails(
                        context,
                        visual,
                        title: 'HISTORY',
                        child: Text(
                          character.description,
                          style: GoogleFonts.inter(
                            color: Colors.white,
                            fontSize: 15,
                            height: 1.5,
                          ),
                        ),
                      );
                    },
                    child: Text(
                      character.description,
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 15,
                        height: 1.4,
                      ),
                    ),
                  ),
                  const SizedBox(height: UiSpace.lg),
                  _DetailCard(
                    title: 'RADAR METRICS',
                    icon: Icons.radar_rounded,
                    visual: visual,
                    onTap: () {
                      _showGlassDetails(
                        context,
                        visual,
                        title: 'RADAR METRICS',
                        child: RadarStatsChart(
                          stats: stats,
                          lineColor: visual.accent,
                          fillColor: visual.accent.withValues(alpha: 0.24),
                          gridColor: visual.cardBorder,
                          labelColor: Colors.white,
                        ),
                      );
                    },
                    child: RadarStatsChart(
                      stats: stats,
                      lineColor: visual.accent,
                      fillColor: visual.accent.withValues(alpha: 0.24),
                      gridColor: visual.cardBorder,
                      labelColor: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<String> _buildPowers(Character value) {
    return [
      'Faction Sync: ${value.factionName} tactical doctrine',
      '${value.model} frame combat adaptation',
      '${_guessRole(value)} role optimization',
      'High mobility strike and precision response',
    ];
  }

  Map<String, double> _buildStats(Character value) {
    final probe = '${value.name} ${value.model}'.toLowerCase();

    var strength = 72.0;
    var speed = 70.0;
    var lore = 74.0;

    if (probe.contains('god') || probe.contains('barbatos')) {
      strength += 16;
    }
    if (probe.contains('00') ||
        probe.contains('astray') ||
        probe.contains('wing')) {
      speed += 14;
    }
    if (probe.contains('cao') ||
        probe.contains('liu') ||
        probe.contains('sun')) {
      lore += 15;
    }
    if (value.faction == Faction.others) {
      strength += 8;
      lore += 6;
    }

    return {
      'Strength': strength.clamp(45, 100),
      'Speed': speed.clamp(45, 100),
      'Lore': lore.clamp(45, 100),
    };
  }

  String _buildHomeWorld(Character value) {
    final probe =
        '${value.name} ${value.model} ${value.description}'.toLowerCase();
    if (probe.contains('m78') || probe.contains('ultra')) {
      return 'Planet M78';
    }

    switch (value.faction) {
      case Faction.shu:
        return 'Shu Area - Dragons Watch Territory';
      case Faction.wei:
        return 'Wei Area - Blue Wing Corporation Domain';
      case Faction.wu:
        return 'Wu Area - Red Tiger Guild Carrier';
      case Faction.others:
        return 'Luoyang - Independent Regime Zone';
    }
  }

  String _guessRole(Character value) {
    final name = value.name.toLowerCase();
    if (name.contains('liu bei') ||
        name.contains('cao cao') ||
        name.contains('sun jian') ||
        name.contains('sun quan')) {
      return 'Commander';
    }
    if (name.contains('zhang fei') ||
        name.contains('lu bu') ||
        name.contains('taishi')) {
      return 'Frontline Breaker';
    }
    if (name.contains('diao chan') || name.contains('sun shang')) {
      return 'Rapid Infiltrator';
    }
    return 'Tactical Warrior';
  }

  void _showGlassDetails(
    BuildContext context,
    CharacterDynamicTheme visual, {
    required String title,
    required Widget child,
  }) {
    showGeneralDialog<void>(
      context: context,
      barrierDismissible: true,
      barrierLabel: title,
      barrierColor: Colors.black.withValues(alpha: 0.5),
      transitionDuration: const Duration(milliseconds: 250),
      pageBuilder: (context, animation, secondaryAnimation) {
        return SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: UiSpace.xl),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
                  child: Container(
                    width: double.infinity,
                    constraints: const BoxConstraints(maxWidth: 560),
                    padding: const EdgeInsets.all(UiSpace.xl),
                    decoration: BoxDecoration(
                      color: visual.glassTint,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: visual.cardBorder.withValues(alpha: 0.9),
                      ),
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  title,
                                  style: GoogleFonts.orbitron(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 18,
                                    letterSpacing: 1.1,
                                  ),
                                ),
                              ),
                              IconButton(
                                onPressed: () => Navigator.of(context).pop(),
                                icon: const Icon(Icons.close_rounded),
                                color: Colors.white,
                              ),
                            ],
                          ),
                          const SizedBox(height: UiSpace.md),
                          child,
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        final curve = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        );
        return FadeTransition(
          opacity: curve,
          child: ScaleTransition(
              scale: Tween(begin: 0.95, end: 1.0).animate(curve), child: child),
        );
      },
    );
  }
}

class _DetailCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final CharacterDynamicTheme visual;
  final VoidCallback onTap;
  final Widget child;

  const _DetailCard({
    required this.title,
    required this.icon,
    required this.visual,
    required this.onTap,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Ink(
          padding: UiSpace.card,
          decoration: BoxDecoration(
            color: visual.cardColor,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: visual.cardBorder),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.18),
                blurRadius: 14,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon, color: visual.accent, size: 18),
                  const SizedBox(width: UiSpace.sm),
                  Expanded(
                    child: Text(
                      title,
                      style: GoogleFonts.orbitron(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.9,
                      ),
                    ),
                  ),
                  Icon(
                    Icons.open_in_new_rounded,
                    color: visual.accent,
                    size: 16,
                  ),
                ],
              ),
              const SizedBox(height: UiSpace.md),
              child,
            ],
          ),
        ),
      ),
    );
  }
}
