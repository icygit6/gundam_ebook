// lib/widgets/faction_badge.dart

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class FactionBadge extends StatelessWidget {
  final String faction;
  final bool small;

  const FactionBadge({super.key, required this.faction, this.small = false});

  @override
  Widget build(BuildContext context) {
    final color = AppTheme.factionColor(faction);
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: small ? 8 : 10,
        vertical: small ? 3 : 5,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: color.withValues(alpha: 0.6), width: 1),
      ),
      child: Text(
        faction.toUpperCase(),
        style: GoogleFonts.cinzel(
          fontSize: small ? 12 : 13,
          fontWeight: FontWeight.w700,
          color: color,
          letterSpacing: 1.5,
        ),
      ),
    );
  }
}
