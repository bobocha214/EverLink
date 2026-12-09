import 'package:flutter/material.dart';

import 'package:everlink/services/settings_service.dart';

/// 单套品牌强调色（accent）在亮 / 暗两套下的主色派生。
///
/// 仅主色系随 accent 变化；次级色（secondary）与三级色（tertiary）由主色
/// 在运行时按 HSL 派生（降饱和 / 转色相），因此不需要为每套配色手写 40 个色值。
class _Accent {
  const _Accent({
    required this.name,
    required this.lightPrimary,
    required this.lightOnPrimary,
    required this.lightPrimaryContainer,
    required this.lightOnPrimaryContainer,
    required this.darkPrimary,
    required this.darkOnPrimary,
    required this.darkPrimaryContainer,
    required this.darkOnPrimaryContainer,
  });

  final String name;
  final Color lightPrimary;
  final Color lightOnPrimary;
  final Color lightPrimaryContainer;
  final Color lightOnPrimaryContainer;
  final Color darkPrimary;
  final Color darkOnPrimary;
  final Color darkPrimaryContainer;
  final Color darkOnPrimaryContainer;
}

/// EverLink 的视觉主题 —— **Material Design 3（Material You）**。
///
/// 相比上一版「扁平描边卡 + 零阴影」的做法，本版完全按 M3 的层级表达方式重写：
///
/// 1. **层级靠色调，不靠描边/投影**：卡片是 [ColorScheme.surface] 填充块，
///    页面底色比卡片低一档（[pageOf]），不再有 1px 边框；弹层用更高的
///    surface container，靠「面」的明度差分层。
/// 2. **带色中性面**：中性灰阶统一混入约 2%~8% 主色（[ColorScheme.primary]），
///    这是 Material You "tonal neutral" 的核心，避免纯灰显得死板。
/// 3. **全套色彩角色**：primary / secondary / tertiary / surface 五级容器 /
///    inverse / outline 全部填充，供任意组件取用，不再出现组件硬编码灰阶。
/// 4. **M3 形状**：按钮与分段控件为胶囊（[StadiumBorder]），卡片 16dp，
///    弹层 28dp，输入框 12dp 圆角。
/// 5. **M3 状态层**：输入框改为 filled 井底 + 2dp 主色聚焦描边，选中态统一用
///    [ColorScheme.secondaryContainer]（导航指示器、分段控件、chip）。
///
/// 主题配色（accent）、圆角风格、玻璃强度等仍可由 [SettingsService] 运行时调整。
class AppTheme {
  AppTheme._();

  /// 主题配色预设（index 与 [SettingsService.accentIndex] 对应）。
  static const List<_Accent> _accents = [
    _Accent(
      name: '青绿',
      lightPrimary: Color(0xFF0F766E),
      lightOnPrimary: Color(0xFFFFFFFF),
      lightPrimaryContainer: Color(0xFFD2F4EE),
      lightOnPrimaryContainer: Color(0xFF004F47),
      darkPrimary: Color(0xFF4DDCC8),
      darkOnPrimary: Color(0xFF00302A),
      darkPrimaryContainer: Color(0xFF0C3B36),
      darkOnPrimaryContainer: Color(0xFF9DEEE2),
    ),
    _Accent(
      name: '蓝',
      lightPrimary: Color(0xFF1565C0),
      lightOnPrimary: Color(0xFFFFFFFF),
      lightPrimaryContainer: Color(0xFFD6E4FF),
      lightOnPrimaryContainer: Color(0xFF0B3D91),
      darkPrimary: Color(0xFF7CB6FF),
      darkOnPrimary: Color(0xFF00305A),
      darkPrimaryContainer: Color(0xFF0E47A6),
      darkOnPrimaryContainer: Color(0xFFE1EFFD),
    ),
    _Accent(
      name: '靛',
      lightPrimary: Color(0xFF3949AB),
      lightOnPrimary: Color(0xFFFFFFFF),
      lightPrimaryContainer: Color(0xFFE0E2F5),
      lightOnPrimaryContainer: Color(0xFF1A237E),
      darkPrimary: Color(0xFFA6B0F0),
      darkOnPrimary: Color(0xFF1A237E),
      darkPrimaryContainer: Color(0xFF283593),
      darkOnPrimaryContainer: Color(0xFFE8EAF6),
    ),
    _Accent(
      name: '紫',
      lightPrimary: Color(0xFF7B1FA2),
      lightOnPrimary: Color(0xFFFFFFFF),
      lightPrimaryContainer: Color(0xFFF3E0F7),
      lightOnPrimaryContainer: Color(0xFF4A0072),
      darkPrimary: Color(0xFFD79BE6),
      darkOnPrimary: Color(0xFF3A004F),
      darkPrimaryContainer: Color(0xFF6A1B9A),
      darkOnPrimaryContainer: Color(0xFFF5E6FB),
    ),
    _Accent(
      name: '玫红',
      lightPrimary: Color(0xFFC2185B),
      lightOnPrimary: Color(0xFFFFFFFF),
      lightPrimaryContainer: Color(0xFFF8D7E5),
      lightOnPrimaryContainer: Color(0xFF7A003C),
      darkPrimary: Color(0xFFF4A2BE),
      darkOnPrimary: Color(0xFF5C002E),
      darkPrimaryContainer: Color(0xFFB3336A),
      darkOnPrimaryContainer: Color(0xFFFCE4EE),
    ),
    _Accent(
      name: '橙',
      lightPrimary: Color(0xFFB85C00),
      lightOnPrimary: Color(0xFFFFFFFF),
      lightPrimaryContainer: Color(0xFFFFE0B2),
      lightOnPrimaryContainer: Color(0xFF7A2E00),
      darkPrimary: Color(0xFFFFB870),
      darkOnPrimary: Color(0xFF4A2600),
      darkPrimaryContainer: Color(0xFF8A4A00),
      darkOnPrimaryContainer: Color(0xFFFFE9D6),
    ),
    _Accent(
      name: '青蓝',
      lightPrimary: Color(0xFF00838F),
      lightOnPrimary: Color(0xFFFFFFFF),
      lightPrimaryContainer: Color(0xFFD0F4F7),
      lightOnPrimaryContainer: Color(0xFF00363B),
      darkPrimary: Color(0xFF6FD6E4),
      darkOnPrimary: Color(0xFF00363B),
      darkPrimaryContainer: Color(0xFF0A6E78),
      darkOnPrimaryContainer: Color(0xFFD6F6FA),
    ),
  ];

  /// 供设置页展示的配色色卡（名称 + 展示色）。
  static List<(String, Color)> get accentOptions =>
      _accents.map((a) => (a.name, a.lightPrimary)).toList();

  /// 圆角风格选项（名称 + 索引）。
  static const List<(String, int)> cornerOptions = [
    ('紧凑', 0),
    ('标准', 1),
    ('宽松', 2),
  ];

  /// 圆角风格 → 半径缩放因子。
  static double _cornerFactor(int style) {
    switch (style) {
      case 0:
        return 0.75;
      case 2:
        return 1.25;
      default:
        return 1.0;
    }
  }

  // —— 色彩工具（M3 tonal 派生）——

  /// M3 的「带色中性面」：**保留主色色相，但把饱和度压到极低**，只靠明度分层。
  ///
  /// 这是 Material You 中性调色板（neutral palette）的实现方式 —— 比直接给灰
  /// 叠一层主色更均匀，不会因主色偏暗/偏亮而让面色「发脏」。
  static Color _neutral(
    Color accent, {
    required bool light,
    required double lightness,
  }) =>
      HSLColor.fromAHSL(
        1,
        HSLColor.fromColor(accent).hue,
        light ? 0.14 : 0.10,
        lightness.clamp(0.0, 1.0),
      ).toColor();

  /// 按比例降低饱和度（用于从 primary 派生 secondary）。
  static Color _muted(Color c, double scale) {
    final h = HSLColor.fromColor(c);
    return h
        .withSaturation((h.saturation * scale).clamp(0.0, 1.0))
        .toColor();
  }

  /// 旋转色相并降低饱和度（用于从 primary 派生 tertiary）。
  static Color _shift(Color c, double degrees, double satScale) {
    final h = HSLColor.fromColor(c);
    return h
        .withHue((h.hue + degrees) % 360)
        .withSaturation((h.saturation * satScale).clamp(0.0, 1.0))
        .toColor();
  }

  /// 依据明度选择该色之上的前景色（保证对比度足够）。
  ///
  /// 0.20 是黑/白文字对比度相等的分界点（sRGB 亮度约 0.179）附近，
  /// 低于它用白字、高于它用近黑字，避免中等明度色块上出现「白字发灰」。
  static Color _on(Color c) =>
      c.computeLuminance() > 0.20 ? const Color(0xFF12100F) : Colors.white;

  /// 构建一套完整的 M3 色彩角色表。
  static ColorScheme _scheme(Brightness brightness, _Accent accent) {
    final light = brightness == Brightness.light;
    final primary = light ? accent.lightPrimary : accent.darkPrimary;
    final onPrimary = light ? accent.lightOnPrimary : accent.darkOnPrimary;
    final primaryContainer = light
        ? accent.lightPrimaryContainer
        : accent.darkPrimaryContainer;
    final onPrimaryContainer = light
        ? accent.lightOnPrimaryContainer
        : accent.darkOnPrimaryContainer;

    // secondary：主色降饱和后的同色相次级色；tertiary：色相偏移的三级色。
    final secondary = _muted(primary, light ? 0.42 : 0.34);
    final secondaryContainer = light
        ? _muted(primaryContainer, 0.40)
        : _muted(primaryContainer, 1.45);
    final tertiary = _shift(primary, 62, light ? 0.55 : 0.40);
    final tertiaryContainer = _shift(primaryContainer, 62, 0.65);

    // —— 中性面阶梯（M3 neutral 调色板：同色相、极低饱和、只靠明度分层）——
    Color n(double lightness) =>
        _neutral(primary, light: light, lightness: lightness);

    final surfaceLowest = n(light ? 1.000 : 0.035);
    final surface = n(light ? 0.988 : 0.090);
    final surfaceLow = n(light ? 0.972 : 0.105);
    final surfaceContainer = n(light ? 0.950 : 0.122);
    final surfaceHigh = n(light ? 0.922 : 0.146);
    final surfaceHighest = n(light ? 0.888 : 0.170);
    final surfaceDim = n(light ? 0.875 : 0.030);
    final surfaceBright = n(light ? 0.995 : 0.225);

    final onSurface = n(light ? 0.100 : 0.900);
    final onSurfaceVariant = n(light ? 0.340 : 0.660);
    final outline = n(light ? 0.720 : 0.440);
    final outlineVariant = n(light ? 0.845 : 0.290);

    final inverseSurface = light ? const Color(0xFF2A3130) : const Color(0xFFE3E7E5);
    final onInverseSurface = light ? const Color(0xFFF0F4F2) : const Color(0xFF2A3130);

    return ColorScheme(
      brightness: brightness,
      primary: primary,
      onPrimary: onPrimary,
      primaryContainer: primaryContainer,
      onPrimaryContainer: onPrimaryContainer,
      secondary: secondary,
      onSecondary: _on(secondary),
      secondaryContainer: secondaryContainer,
      onSecondaryContainer: _on(secondaryContainer),
      tertiary: tertiary,
      onTertiary: _on(tertiary),
      tertiaryContainer: tertiaryContainer,
      onTertiaryContainer: _on(tertiaryContainer),
      error: light ? const Color(0xFFB3261E) : const Color(0xFFF2B8B5),
      onError: light ? const Color(0xFFFFFFFF) : const Color(0xFF601410),
      errorContainer: light ? const Color(0xFFF9DEDC) : const Color(0xFF8C1D18),
      onErrorContainer: light ? const Color(0xFF410E0B) : const Color(0xFFF9DEDC),
      surface: surface,
      onSurface: onSurface,
      surfaceDim: surfaceDim,
      surfaceBright: surfaceBright,
      surfaceContainerLowest: surfaceLowest,
      surfaceContainerLow: surfaceLow,
      surfaceContainer: surfaceContainer,
      surfaceContainerHigh: surfaceHigh,
      surfaceContainerHighest: surfaceHighest,
      onSurfaceVariant: onSurfaceVariant,
      outline: outline,
      outlineVariant: outlineVariant,
      inverseSurface: inverseSurface,
      onInverseSurface: onInverseSurface,
      inversePrimary: light ? accent.darkPrimary : accent.lightPrimary,
      shadow: const Color(0xFF000000),
      scrim: const Color(0xFF000000),
      surfaceTint: primary,
    );
  }

  // —— 供页面 / 壳层复用的语义面 ——

  /// 页面底色：比卡片低一档的带色中性面（M3 的 "surface" 底层）。
  static Color pageOf(ColorScheme s) => _neutral(
        s.primary,
        light: s.brightness == Brightness.light,
        lightness: s.brightness == Brightness.light ? 0.930 : 0.045,
      );

  /// 内容面板（卡片）底色。
  static Color panelOf(ColorScheme s) => s.surface;

  /// 弹层（Dialog / BottomSheet / Menu）底色：亮色更亮、暗色更高一级。
  static Color sheetOf(ColorScheme s) => s.brightness == Brightness.light
      ? s.surfaceContainerLowest
      : s.surfaceContainerHigh;

  /// 输入类控件（TextField / 下拉框）的 filled 井底。
  static Color fieldOf(ColorScheme s) => s.surfaceContainerHigh;

  /// 根据亮度与当前设置（accent / 圆角 / 玻璃）构建一套完整的 [ThemeData]。
  static ThemeData build(Brightness brightness) {
    final settings = SettingsService.instance;
    final accent = _accents[
        settings.accentIndex.clamp(0, _accents.length - 1)];
    final scheme = _scheme(brightness, accent);
    final isLight = brightness == Brightness.light;
    final f = _cornerFactor(settings.cornerStyle.clamp(0, 2));

    // 启用自定义背景时，把“内容容器”改为半透明表面以透出底层背景，
    // 使整体协调；关闭背景时保持原本的不透明纯色。
    final bgOn = settings.backgroundEnabled;
    Color face(Color c, double alpha) =>
        bgOn ? c.withValues(alpha: alpha) : c;

    final cardColor = face(scheme.surface, 0.82);
    final sheetColor = face(sheetOf(scheme), 0.90);
    final fieldColor = face(fieldOf(scheme), 0.72);

    final cardRadius = BorderRadius.circular(16 * f);
    final fieldRadius = BorderRadius.circular(12 * f);
    final sheetRadius = BorderRadius.circular(28 * f);

    // M3：按钮、分段控件、chip 的外形为完整胶囊。
    const pill = StadiumBorder();

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      // 背景由全局 AppBackground 提供（纯色 / 预设渐变 / 本地图），
      // 这里置透明以透出底层背景。
      scaffoldBackgroundColor: Colors.transparent,
      canvasColor: cardColor,
      cardColor: cardColor,
      dividerColor: scheme.outlineVariant,
      shadowColor: Colors.transparent,
      // —— 顶栏：M3 flat top app bar，滚动不投影 ——
      appBarTheme: AppBarTheme(
        backgroundColor: bgOn ? cardColor : pageOf(scheme),
        foregroundColor: scheme.onSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: scheme.onSurface,
          letterSpacing: -0.2,
        ),
        iconTheme: IconThemeData(color: scheme.onSurfaceVariant),
      ),
      // —— 卡片：M3 elevated/filled card —— 色调填充、无描边、无投影 ——
      cardTheme: CardThemeData(
        color: cardColor,
        surfaceTintColor: Colors.transparent,
        shadowColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: cardRadius),
        clipBehavior: Clip.antiAlias,
        margin: EdgeInsets.zero,
      ),
      dividerTheme: DividerThemeData(
        color: scheme.outlineVariant,
        thickness: 1,
        space: 1,
      ),
      listTileTheme: const ListTileThemeData(
        contentPadding: EdgeInsets.symmetric(horizontal: 16),
        minLeadingWidth: 0,
      ),
      // —— 按钮：M3 pill，主按钮为 primary filled ——
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: pill,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
          textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          shape: pill,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
          textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          shape: pill,
          side: BorderSide(color: scheme.outline),
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
          textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          shape: pill,
          foregroundColor: scheme.primary,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),
      ),
      // —— 输入：M3 filled 井底 + 聚焦 2dp 主色描边 ——
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: fieldColor,
        isDense: false,
        border: OutlineInputBorder(
          borderRadius: fieldRadius,
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: fieldRadius,
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: fieldRadius,
          borderSide: BorderSide(color: scheme.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: fieldRadius,
          borderSide: BorderSide(color: scheme.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: fieldRadius,
          borderSide: BorderSide(color: scheme.error, width: 2),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        hintStyle: TextStyle(color: scheme.onSurfaceVariant),
        labelStyle: TextStyle(color: scheme.onSurfaceVariant),
        floatingLabelStyle: TextStyle(color: scheme.primary),
        prefixIconColor: scheme.onSurfaceVariant,
        suffixIconColor: scheme.onSurfaceVariant,
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: scheme.primary,
        selectionColor: scheme.primary.withValues(alpha: 0.24),
        selectionHandleColor: scheme.primary,
      ),
      // —— 弹层：M3 dialog 28dp 圆角、面为最高一级容器 ——
      dialogTheme: DialogThemeData(
        backgroundColor: sheetColor,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: sheetRadius),
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: scheme.onSurface,
        ),
        contentTextStyle: TextStyle(
          fontSize: 14,
          height: 1.5,
          color: scheme.onSurfaceVariant,
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: sheetColor,
        surfaceTintColor: Colors.transparent,
        modalBackgroundColor: sheetColor,
        elevation: 0,
        modalElevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(28 * f),
          ),
        ),
        clipBehavior: Clip.antiAlias,
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: sheetColor,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: TextStyle(color: scheme.onSurface, fontSize: 14),
      ),
      // —— 导航：M3 NavigationBar（贴底停靠）指示器用 secondaryContainer ——
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: bgOn ? cardColor : scheme.surfaceContainer,
        surfaceTintColor: Colors.transparent,
        indicatorColor: scheme.secondaryContainer,
        indicatorShape: const StadiumBorder(),
        elevation: 0,
        height: 80,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
            color: selected
                ? scheme.onSurface
                : scheme.onSurfaceVariant,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            size: 24,
            color: selected
                ? scheme.onSecondaryContainer
                : scheme.onSurfaceVariant,
          );
        }),
      ),
      // —— 分段控件（设置页 / 功能码切换）——
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          shape: const WidgetStatePropertyAll(pill),
          side: WidgetStatePropertyAll(
            BorderSide(color: scheme.outline),
          ),
          textStyle: const WidgetStatePropertyAll(
            TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          ),
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return scheme.secondaryContainer;
            }
            return Colors.transparent;
          }),
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return scheme.onSecondaryContainer;
            }
            return scheme.onSurfaceVariant;
          }),
        ),
      ),
      // —— Tab / Chip / 状态色 ——
      tabBarTheme: TabBarThemeData(
        labelColor: scheme.primary,
        unselectedLabelColor: scheme.onSurfaceVariant,
        indicatorColor: scheme.primary,
        indicatorSize: TabBarIndicatorSize.tab,
        dividerColor: scheme.outlineVariant,
        labelStyle:
            const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
        unselectedLabelStyle:
            const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        side: BorderSide(color: scheme.outlineVariant),
        backgroundColor: Colors.transparent,
        selectedColor: scheme.secondaryContainer,
        labelStyle: TextStyle(color: scheme.onSurfaceVariant, fontSize: 13),
        secondaryLabelStyle: TextStyle(color: scheme.onSecondaryContainer),
        showCheckmark: true,
        checkmarkColor: scheme.onSecondaryContainer,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return scheme.onPrimary;
          return scheme.outline;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return scheme.primary;
          return scheme.surfaceContainerHighest;
        }),
        trackOutlineColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return Colors.transparent;
          return scheme.outline;
        }),
      ),
      checkboxTheme: CheckboxThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(2)),
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return scheme.primary;
          return Colors.transparent;
        }),
        checkColor: WidgetStatePropertyAll(scheme.onPrimary),
        side: BorderSide(color: scheme.outline, width: 1.6),
      ),
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return scheme.primary;
          return scheme.onSurfaceVariant;
        }),
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: scheme.primary,
        inactiveTrackColor: scheme.surfaceContainerHighest,
        thumbColor: scheme.primary,
        overlayColor: scheme.primary.withValues(alpha: 0.12),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: scheme.primary,
        linearTrackColor: scheme.surfaceContainerHighest,
        circularTrackColor: scheme.surfaceContainerHighest,
      ),
      // —— 反色反馈层 ——
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: scheme.inverseSurface,
        contentTextStyle: TextStyle(color: scheme.onInverseSurface, fontSize: 14),
        actionTextColor: scheme.inversePrimary,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: scheme.inverseSurface,
          borderRadius: BorderRadius.circular(8),
        ),
        textStyle: TextStyle(color: scheme.onInverseSurface, fontSize: 12),
      ),
      scrollbarTheme: ScrollbarThemeData(
        thumbColor: WidgetStatePropertyAll(
          scheme.onSurfaceVariant.withValues(alpha: isLight ? 0.34 : 0.42),
        ),
        radius: const Radius.circular(8),
        thickness: const WidgetStatePropertyAll(6),
      ),
      visualDensity: VisualDensity.adaptivePlatformDensity,
    );
  }
}
