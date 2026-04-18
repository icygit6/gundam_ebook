// lib/main.dart

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'theme/app_theme.dart';
import 'screens/home_screen.dart';
import 'screens/character_screen.dart';
import 'screens/chapters_screen.dart';
import 'screens/gallery_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const ProviderScope(child: SangokuApp()));
}

class SangokuApp extends StatelessWidget {
  const SangokuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SD Gundam Sangoku Soketsuden',
      theme: AppTheme.theme,
      debugShowCheckedModeBanner: false,
      home: const MainNavScreen(),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Main navigation shell with bottom nav + music toggle
// ─────────────────────────────────────────────────────────────

class MainNavScreen extends StatefulWidget {
  const MainNavScreen({super.key});

  @override
  State<MainNavScreen> createState() => _MainNavScreenState();
}

class _MainNavScreenState extends State<MainNavScreen> {
  int _selectedIndex = 0;
  bool _musicPlaying = false;
  final AudioPlayer _audioPlayer = AudioPlayer();

  static const List<Widget> _pages = [
    HomeScreen(),
    CharactersScreen(),
    ChaptersScreen(),
    GalleryScreen(),
  ];

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  Future<void> _toggleMusic() async {
    if (_musicPlaying) {
      await _audioPlayer.pause();
      setState(() => _musicPlaying = false);
    } else {
      // Uses a freely available ambient/lofi track from web
      // Replace this URL with a locally bundled asset for production use:
      // await _audioPlayer.setAsset('assets/audio/bgm.mp3');
      try {
        await _audioPlayer.setSourceUrl(
          'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3',
        );
        await _audioPlayer.setVolume(0.3);
        await _audioPlayer.setReleaseMode(ReleaseMode.loop);
        await _audioPlayer.resume();
        setState(() => _musicPlaying = true);
      } catch (_) {
        // Silently ignore if audio unavailable in emulator
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      // ── Floating music button ──
      floatingActionButton: FloatingActionButton.small(
        onPressed: _toggleMusic,
        backgroundColor: AppColors.surfaceCard,
        tooltip: _musicPlaying ? 'Pause BGM' : 'Play BGM',
        shape: const CircleBorder(
          side: BorderSide(color: AppColors.gold, width: 1.5),
        ),
        child: Icon(
          _musicPlaying ? Icons.music_note : Icons.music_off,
          color: _musicPlaying ? AppColors.gold : AppColors.textSecondary,
          size: 18,
        ),
      ),
      // ── Bottom Navigation ──
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(
            top: BorderSide(color: AppColors.divider, width: 1),
          ),
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (index) => setState(() => _selectedIndex = index),
          backgroundColor: AppColors.surface,
          selectedItemColor: AppColors.gold,
          unselectedItemColor: AppColors.textSecondary,
          showUnselectedLabels: true,
          type: BottomNavigationBarType.fixed,
          elevation: 0,
          selectedLabelStyle: GoogleFonts.cinzel(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.8,
          ),
          unselectedLabelStyle: GoogleFonts.cinzel(
            fontSize: 12,
            letterSpacing: 0.8,
          ),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.people_outline),
              activeIcon: Icon(Icons.people),
              label: 'Characters',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.auto_stories_outlined),
              activeIcon: Icon(Icons.auto_stories),
              label: 'Chapters',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.grid_view_outlined),
              activeIcon: Icon(Icons.grid_view),
              label: 'Gallery',
            ),
          ],
        ),
      ),
    );
  }
}
