import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/character.dart';
import '../theme/character_dynamic_theme.dart';

final characterThemeProvider =
    Provider.family<CharacterDynamicTheme, Character>(
  (ref, character) => CharacterThemeResolver.resolve(character),
);
