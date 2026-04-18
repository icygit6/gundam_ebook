// lib/screens/home_screen.dart

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../data/app_data.dart';
import 'character_screen.dart';
import 'chapters_screen.dart';
import 'gallery_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Hero App Bar
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  // Background image
                  Image.network(
                    AppData.homeHeroImage,
                    fit: BoxFit.contain,
                    filterQuality: FilterQuality.high,
                    alignment: Alignment.bottomCenter,
                  ),
                  // Light overlay
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.center,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          AppColors.background.withValues(alpha: 0.78),
                        ],
                      ),
                    ),
                  ),
                  // Decorative circles removed for cleaner look
                ],
              ),
            ),
            title: Image.network(
              AppData.soketsudenLogo,
              fit: BoxFit.contain,
              height: 52,
              filterQuality: FilterQuality.high,
            ),
          ),

          // Content
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 28),

                // Quick stats row
                _buildStatsRow(context),

                const SizedBox(height: 28),

                // Section title
                _buildSectionTitle(context, 'EXPLORE'),
                const SizedBox(height: 14),

                // Navigation Cards
                _buildNavCard(
                  context,
                  icon: Icons.people_alt_outlined,
                  title: 'Characters',
                  subtitle:
                      '${AppData.characters.length} warriors across 4 factions',
                  color: AppColors.shu,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CharactersScreen()),
                  ),
                ),
                _buildNavCard(
                  context,
                  icon: Icons.auto_stories_outlined,
                  title: 'Story Chapters',
                  subtitle:
                      '${AppData.chapters.length} chapters of the epic saga',
                  color: AppColors.wei,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ChaptersScreen()),
                  ),
                ),
                _buildNavCard(
                  context,
                  icon: Icons.grid_view_outlined,
                  title: 'Gallery',
                  subtitle: '${AppData.galleryImages.length} artwork pieces',
                  color: AppColors.wu,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const GalleryScreen()),
                  ),
                ),

                const SizedBox(height: 28),

                // Factions Section
                _buildSectionTitle(context, 'FACTIONS'),
                const SizedBox(height: 14),
                _buildFactionsRow(context),

                const SizedBox(height: 28),

                // About section
                _buildAboutSection(context),

                const SizedBox(height: 32),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          _buildStat(context, '${AppData.characters.length}', 'Warriors'),
          _buildStatDivider(),
          _buildStat(context, '${AppData.chapters.length}', 'Chapters'),
          _buildStatDivider(),
          _buildStat(context, '4', 'Factions'),
          _buildStatDivider(),
          _buildStat(context, '${AppData.galleryImages.length}', 'Artworks'),
        ],
      ),
    );
  }

  Widget _buildStat(BuildContext context, String value, String label) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: GoogleFonts.cinzel(
              fontSize: 29,
              fontWeight: FontWeight.w700,
              color: AppColors.gold,
            ),
          ),
          Text(
            label.toUpperCase(),
            style: GoogleFonts.cinzel(
              fontSize: 12,
              color: AppColors.textSecondary,
              letterSpacing: 1.2,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatDivider() {
    return Container(
      width: 1,
      height: 36,
      color: AppColors.divider,
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Container(width: 3, height: 18, color: AppColors.gold),
          const SizedBox(width: 10),
          Text(
            title,
            style: GoogleFonts.cinzel(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColors.gold,
              letterSpacing: 3.0,
            ),
          ),
          const SizedBox(width: 10),
          const Expanded(child: Divider(color: AppColors.divider)),
        ],
      ),
    );
  }

  Widget _buildNavCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AppColors.surfaceCard,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.divider),
          ),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: color.withValues(alpha: 0.4)),
                ),
                child: Icon(icon, color: color, size: 26),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.cinzel(
                        fontSize: 21,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                        letterSpacing: 0.8,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      style: GoogleFonts.crimsonPro(
                        fontSize: 17,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: color, size: 22),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFactionsRow(BuildContext context) {
    final factions = [
      {'name': 'Shu', 'kanji': '蜀', 'color': AppColors.shu},
      {'name': 'Wei', 'kanji': '魏', 'color': AppColors.wei},
      {'name': 'Wu', 'kanji': '呉', 'color': AppColors.wu},
      {'name': 'Others', 'kanji': '他', 'color': AppColors.others},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: factions.map((f) {
          final color = f['color'] as Color;
          final name = f['name'] as String;
          final kanji = f['kanji'] as String;
          return Expanded(
            child: GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CharactersScreen()),
              ),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: color.withValues(alpha: 0.4)),
                ),
                child: Column(
                  children: [
                    Text(
                      kanji,
                      style: GoogleFonts.notoSansJp(
                        fontSize: 31,
                        color: color,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      name.toUpperCase(),
                      style: GoogleFonts.cinzel(
                        fontSize: 12,
                        color: color,
                        letterSpacing: 1.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildAboutSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: AppColors.surfaceCard,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.divider),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'ABOUT THE SERIES',
              style: GoogleFonts.cinzel(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColors.gold,
                letterSpacing: 2.5,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'SD Gundam World: Sangoku Soketsuden centers on four power zones: Shu Area led by Dragons Watch, Wei Area ruled by Blue Wing Corporation, Wu Area defended by the Red Tiger guild, and Luoyang under Dong Zhuo. As BUG outbreaks spread and Trinity energy grows scarce, each faction fights to protect its people and secure its future.',
              style: GoogleFonts.crimsonPro(
                fontSize: 18,
                color: AppColors.textSecondary,
                height: 1.7,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
