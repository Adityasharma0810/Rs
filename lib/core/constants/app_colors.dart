import 'package:material_ui/material_ui.dart';

/// The RaahSetu light colour system.
///
/// Every colour in the application should come from this file so the
/// visual language stays consistent across both role-based experiences.
abstract final class AppColors {
  static const Color primary = Color(0xFF26785C);
  static const Color primaryDark = Color(0xFF1B5A45);
  static const Color primaryLight = Color(0xFFEAF5EE);

  static const Color secondary = Color(0xFF3B82A0);
  static const Color secondaryLight = Color(0xFFEDF5FA);

  static const Color background = Color(0xFFF7F8F7);
  static const Color surface = Color(0xFFFFFFFF);

  static const Color textPrimary = Color(0xFF25352F);
  static const Color textSecondary = Color(0xFF56645D);
  static const Color textMuted = Color(0xFF66736D);

  static const Color success = Color(0xFF269B69);
  static const Color successLight = Color(0xFFE8F6EF);
  static const Color warning = Color(0xFFE9A23B);
  static const Color warningLight = Color(0xFFFDF4E4);
  static const Color error = Color(0xFFD85C5C);
  static const Color errorLight = Color(0xFFFBEDED);

  static const Color border = Color(0xFFDBE3DE);
  static const Color softGreen = Color(0xFFEAF5EE);
  static const Color softBlue = Color(0xFFEDF5FA);
  static const Color softGrey = Color(0xFFF1F4F2);
  static const Color softCream = Color(0xFFFBF8F0);

  static const Color mapBackground = Color(0xFFF1F6F1);
  static const Color mapField = Color(0xFFEAF2E8);
  static const Color mapFieldAlt = Color(0xFFF4F8EF);
  static const Color mapWater = Color(0xFFDDEFF5);
  static const Color mapRoad = Color(0xFFFFFFFF);
  static const Color mapRoadEdge = Color(0xFFDCE5DE);
  static const Color mapRoadSecondary = Color(0xFFF8FBF8);
  static const Color mapLabel = Color(0xFFA7B3AC);

  static const Color shadow = Color(0x0F1D3B2F);
  static const Color shadowStrong = Color(0x1A1D3B2F);

  static const Color logoDeep = Color(0xFF1B5A45);
  static const Color logoMint = Color(0xFF8FD3B5);

  static const List<Color> avatarPalette = <Color>[
    Color(0xFF26785C),
    Color(0xFF3B82A0),
    Color(0xFFB7791F),
    Color(0xFF7A5AA6),
    Color(0xFF3C7A62),
    Color(0xFFB25E5E),
  ];
}
