import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract final class Luxury {
  static const black = Color(0xFF080807);
  static const panel = Color(0xFF151411);
  static const panel2 = Color(0xFF201D17);
  static const gold = Color(0xFFD7B56D);
  static const goldBright = Color(0xFFF2D89A);
  static const muted = Color(0xFF9B907D);
  static const ivory = Color(0xFFF4EFE5);
  static const line = Color(0xFF51432B);

  static ThemeData get theme {
    final base = ThemeData.dark(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: black,
      colorScheme: const ColorScheme.dark(
        primary: gold, secondary: goldBright, surface: panel,
        onPrimary: black, onSurface: ivory, error: Color(0xFFE77970),
      ),
      textTheme: GoogleFonts.manropeTextTheme(base.textTheme).apply(
        bodyColor: ivory, displayColor: ivory,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: black, foregroundColor: ivory, elevation: 0,
        centerTitle: false, titleSpacing: 20,
      ),
      cardTheme: CardThemeData(
        color: panel, elevation: 0, margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: line, width: .7),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true, fillColor: panel2,
        labelStyle: const TextStyle(color: muted),
        hintStyle: const TextStyle(color: muted),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: line),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: gold, width: 1.4),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: const Color(0xFF100F0D),
        indicatorColor: gold.withValues(alpha: .16),
        labelTextStyle: WidgetStateProperty.all(
          const TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: gold, foregroundColor: black,
          minimumSize: const Size(48, 52),
          textStyle: const TextStyle(fontWeight: FontWeight.w800, letterSpacing: 1),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: goldBright,
          side: const BorderSide(color: line),
          minimumSize: const Size(48, 48),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
      dividerTheme: const DividerThemeData(color: line, thickness: .7),
    );
  }
}

class BrandMark extends StatelessWidget {
  const BrandMark({super.key, this.compact = false, this.size = 42});
  final bool compact;
  final double size;

  @override
  Widget build(BuildContext context) => Container(
    width: size, height: size,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(size * .28),
      gradient: const LinearGradient(
        begin: Alignment.topLeft, end: Alignment.bottomRight,
        colors: [Color(0xFFFFE6A7), Luxury.gold, Color(0xFF76521D)],
      ),
      boxShadow: [BoxShadow(color: Luxury.gold.withValues(alpha: .18), blurRadius: 18)],
    ),
    child: compact
      ? Icon(Icons.content_cut_rounded, color: Luxury.black, size: size * .58)
      : Stack(alignment: Alignment.center, children: [
          Icon(Icons.shield_rounded, color: Luxury.black, size: size * .82),
          Positioned(top: size * .15, child: Icon(Icons.workspace_premium_rounded,
            color: const Color(0xFF8B6428), size: size * .20)),
          Positioned(top: size * .36, child: Text('RB', style: TextStyle(
            color: const Color(0xFF8B6428), fontSize: size * .22,
            fontWeight: FontWeight.w900, letterSpacing: -.8))),
        ]),
  );
}

class BrandWordmark extends StatelessWidget {
  const BrandWordmark({super.key, this.subtitle = 'BARBER • GROOMING • EXPERIENCE'});
  final String subtitle;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      const BrandMark(),
      const SizedBox(width: 12),
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text("ROGER'S BARBER",
          style: GoogleFonts.cinzel(fontSize: 17, fontWeight: FontWeight.w700,
            letterSpacing: 1.1, color: Luxury.goldBright)),
        Text(subtitle, style: const TextStyle(fontSize: 8, letterSpacing: 1.35,
          color: Luxury.muted, fontWeight: FontWeight.w700)),
      ]),
    ],
  );
}

class SectionHeading extends StatelessWidget {
  const SectionHeading(this.title, {super.key, this.action, this.onAction});
  final String title;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(child: Text(title.toUpperCase(),
        style: GoogleFonts.manrope(fontSize: 11, fontWeight: FontWeight.w800,
          letterSpacing: 1.7, color: Luxury.goldBright))),
      if (action != null) TextButton(onPressed: onAction,
        child: Text(action!, style: const TextStyle(color: Luxury.gold, fontSize: 11))),
    ],
  );
}

class LuxuryHero extends StatelessWidget {
  const LuxuryHero({super.key, required this.title, required this.description,
    required this.actionLabel, required this.onAction});
  final String title, description, actionLabel;
  final VoidCallback onAction;

  static const imageUrl = 'https://images.unsplash.com/photo-1792523227995-9ac04cf1d94d?auto=format&fit=crop&fm=jpg&ixlib=rb-4.1.0&q=78&w=1400';

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(22),
    child: SizedBox(height: 270, child: Stack(fit: StackFit.expand, children: [
      Image.network(imageUrl, fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => Container(
          decoration: const BoxDecoration(gradient: LinearGradient(
            colors: [Color(0xFF3A2C18), Luxury.black],
            begin: Alignment.topRight, end: Alignment.bottomLeft)),
          child: const Center(child: Icon(Icons.content_cut, size: 100, color: Luxury.gold))),
      ),
      DecoratedBox(decoration: BoxDecoration(gradient: LinearGradient(
        begin: Alignment.topCenter, end: Alignment.bottomCenter,
        colors: [Colors.black.withValues(alpha: .05), Colors.black.withValues(alpha: .92)],
        stops: const [0.15, 1]))),
      Padding(padding: const EdgeInsets.all(20), child: Column(
        crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.end,
        children: [
          const Text('EXPERIÊNCIA EXCLUSIVA', style: TextStyle(
            color: Luxury.goldBright, fontSize: 9, letterSpacing: 2.2, fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          Text(title, style: GoogleFonts.cinzel(fontSize: 25, height: 1.12,
            fontWeight: FontWeight.w700, color: Colors.white)),
          const SizedBox(height: 8),
          Text(description, style: const TextStyle(fontSize: 11, color: Color(0xFFE0D8C9), height: 1.5)),
          const SizedBox(height: 14),
          FilledButton.icon(onPressed: onAction,
            icon: const Icon(Icons.calendar_month_rounded, size: 17),
            label: Text(actionLabel, style: const TextStyle(fontSize: 10))),
        ],
      )),
    ])),
  );
}

class LuxuryTile extends StatelessWidget {
  const LuxuryTile({super.key, required this.icon, required this.title,
    required this.subtitle, this.trailing, this.onTap});
  final IconData icon;
  final String title, subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: Luxury.panel, borderRadius: BorderRadius.circular(16),
    child: InkWell(onTap: onTap, borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Luxury.line, width: .7)),
        child: Row(children: [
          Container(width: 44, height: 44,
            decoration: BoxDecoration(color: Luxury.gold.withValues(alpha: .10),
              borderRadius: BorderRadius.circular(13)),
            child: Icon(icon, color: Luxury.gold, size: 22)),
          const SizedBox(width: 13),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800)),
            const SizedBox(height: 3),
            Text(subtitle, style: const TextStyle(fontSize: 10, color: Luxury.muted)),
          ])),
          trailing ?? const Icon(Icons.chevron_right_rounded, color: Luxury.muted),
        ]),
      )),
  );
}

class GoldMetric extends StatelessWidget {
  const GoldMetric({super.key, required this.label, required this.value, required this.icon});
  final String label, value;
  final IconData icon;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(15),
    decoration: BoxDecoration(
      color: Luxury.panel, borderRadius: BorderRadius.circular(16),
      border: Border.all(color: Luxury.line, width: .7),
    ),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Icon(icon, color: Luxury.gold, size: 19),
      const SizedBox(height: 13),
      Text(value, style: GoogleFonts.cinzel(fontSize: 22, color: Luxury.goldBright,
        fontWeight: FontWeight.w700)),
      const SizedBox(height: 3),
      Text(label.toUpperCase(), style: const TextStyle(fontSize: 8,
        letterSpacing: 1.1, color: Luxury.muted, fontWeight: FontWeight.w700)),
    ]),
  );
}

class AnimatedPage extends StatelessWidget {
  const AnimatedPage({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(begin: .96, end: 1), duration: const Duration(milliseconds: 360),
    curve: Curves.easeOutCubic,
    builder: (context, value, animationChild) => Opacity(opacity: value,
      child: Transform.translate(offset: Offset(0, 12 * (1 - value)), child: this.child)),
  );
}

class LuxuryIntro extends StatefulWidget {
  const LuxuryIntro({super.key, required this.child});
  final Widget child;
  @override
  State<LuxuryIntro> createState() => _LuxuryIntroState();
}

class _LuxuryIntroState extends State<LuxuryIntro> {
  bool visible = true;
  bool checkedMotion = false;
  void dismiss() { if (mounted) setState(() => visible = false); }
  @override
  void initState() {
    super.initState();
    Future<void>.delayed(const Duration(milliseconds: 1650), dismiss);
  }
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!checkedMotion) {
      checkedMotion = true;
      if (MediaQuery.of(context).disableAnimations) visible = false;
    }
  }
  @override
  Widget build(BuildContext context) => AnimatedSwitcher(
    duration: const Duration(milliseconds: 520),
    switchInCurve: Curves.easeOutCubic,
    switchOutCurve: Curves.easeInCubic,
    child: visible
      ? _LuxurySplash(key: const ValueKey('intro'), onSkip: dismiss)
      : KeyedSubtree(key: const ValueKey('app'), child: widget.child),
  );
}

class _LuxurySplash extends StatelessWidget {
  const _LuxurySplash({super.key, required this.onSkip});
  final VoidCallback onSkip;
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Luxury.black,
    body: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
      TweenAnimationBuilder<double>(
        tween: Tween(begin: .68, end: 1), duration: const Duration(milliseconds: 900),
        curve: Curves.elasticOut,
        builder: (_, value, child) => Transform.scale(scale: value, child: child),
        child: const BrandMark(size: 96),
      ),
      const SizedBox(height: 22),
      Text("ROGER'S BARBER", style: GoogleFonts.cinzel(fontSize: 23,
        color: Luxury.goldBright, fontWeight: FontWeight.w700, letterSpacing: 2.1)),
      const SizedBox(height: 8),
      const Text('BLACK GOLD LUXURY EXPERIENCE', style: TextStyle(
        color: Luxury.muted, fontSize: 8, letterSpacing: 2.4, fontWeight: FontWeight.w700)),
      const SizedBox(height: 28),
      SizedBox(width: 72, child: LinearProgressIndicator(
        minHeight: 2, backgroundColor: Luxury.line, color: Luxury.gold)),
      const SizedBox(height: 14),
      TextButton(onPressed: onSkip, child: const Text('PULAR INTRODUÇÃO',
        style: TextStyle(color: Luxury.muted, fontSize: 9, letterSpacing: 1.2))),
    ])),
  );
}
