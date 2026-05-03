// ============================================================
//  LAB 1 – First Flutter Application
//  Practise 4: Custom UI — Personal Welcome / Business Card
// ============================================================

import 'package:flutter/material.dart';

void main() {
  runApp(const FirstApp());
}

// ─── Root App ────────────────────────────────────────────────
class FirstApp extends StatelessWidget {
  const FirstApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My First Flutter App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6C63FF),
          brightness: Brightness.dark,
        ),
      ),
      home: const WelcomeScreen(),
    );
  }
}

// ─── Welcome / Business Card Screen ──────────────────────────
class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with TickerProviderStateMixin {
  // Animation controllers
  late final AnimationController _fadeCtrl;
  late final AnimationController _slideCtrl;

  late final Animation<double> _fadeAnim;
  late final Animation<Offset> _slideAnim;
  late final Animation<double> _cardFade;

  @override
  void initState() {
    super.initState();

    // Fade-in for avatar
    _fadeCtrl = AnimationController(
      duration: const Duration(milliseconds: 900),
      vsync: this,
    )..forward();

    _fadeAnim = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeIn);

    // Slide-up for card content
    _slideCtrl = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.35),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _slideCtrl, curve: Curves.easeOutCubic));

    _cardFade = CurvedAnimation(parent: _slideCtrl, curve: Curves.easeIn);

    // Stagger the card animation
    Future.delayed(const Duration(milliseconds: 400), () {
      if (mounted) _slideCtrl.forward();
    });
  }

  @override
  void dispose() {
    _fadeCtrl.dispose();
    _slideCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // Gradient background
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF1A1A2E),
              Color(0xFF16213E),
              Color(0xFF0F3460),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 40),
            child: Column(
              children: [
                // ── Avatar ──────────────────────────────────
                FadeTransition(
                  opacity: _fadeAnim,
                  child: const _AvatarWidget(),
                ),
                const SizedBox(height: 28),

                // ── Business Card ────────────────────────────
                SlideTransition(
                  position: _slideAnim,
                  child: FadeTransition(
                    opacity: _cardFade,
                    child: const _BusinessCard(),
                  ),
                ),
                const SizedBox(height: 28),

                // ── Skills ───────────────────────────────────
                SlideTransition(
                  position: _slideAnim,
                  child: FadeTransition(
                    opacity: _cardFade,
                    child: const _SkillsWidget(),
                  ),
                ),
                const SizedBox(height: 28),

                // ── Footer ───────────────────────────────────
                FadeTransition(
                  opacity: _cardFade,
                  child: const _FooterWidget(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─── Avatar Widget ────────────────────────────────────────────
class _AvatarWidget extends StatelessWidget {
  const _AvatarWidget();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Avatar circle with gradient border
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              colors: [Color(0xFF6C63FF), Color(0xFFFF6584)],
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF6C63FF).withOpacity(0.4),
                blurRadius: 24,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Container(
            width: 110,
            height: 110,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFF1A1A2E),
            ),
            child: const Center(
              child: Text(
                '👨‍💻',
                style: TextStyle(fontSize: 52),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        // Welcome text
        const Text(
          'Welcome to My App!',
          style: TextStyle(
            fontSize: 14,
            color: Color(0xFF9B8FFF),
            letterSpacing: 2.5,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

// ─── Business Card ────────────────────────────────────────────
class _BusinessCard extends StatelessWidget {
  const _BusinessCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.07),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: Colors.white.withOpacity(0.12),
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6C63FF).withOpacity(0.15),
            blurRadius: 30,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Name
          const Text(
            'Nguyen Van A',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              height: 1.1,
            ),
          ),
          const SizedBox(height: 6),
          // Title badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF6C63FF), Color(0xFFFF6584)],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'Flutter Developer',
              style: TextStyle(
                fontSize: 12,
                color: Colors.white,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5,
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Divider(color: Colors.white12),
          const SizedBox(height: 20),
          // Info rows
          _InfoRow(icon: Icons.badge_outlined,      label: 'Student ID', value: '20231234'),
          const SizedBox(height: 14),
          _InfoRow(icon: Icons.school_outlined,     label: 'University', value: 'FPT University'),
          const SizedBox(height: 14),
          _InfoRow(icon: Icons.class_outlined,      label: 'Class',      value: 'SE1800'),
          const SizedBox(height: 14),
          _InfoRow(icon: Icons.email_outlined,      label: 'Email',      value: 'a.nv@fpt.edu.vn'),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: const Color(0xFF6C63FF).withOpacity(0.15),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 18, color: const Color(0xFF9B8FFF)),
        ),
        const SizedBox(width: 14),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label,
                style: const TextStyle(
                    fontSize: 11, color: Colors.white38, letterSpacing: 0.5)),
            const SizedBox(height: 2),
            Text(value,
                style: const TextStyle(
                    fontSize: 15, color: Colors.white, fontWeight: FontWeight.w600)),
          ],
        ),
      ],
    );
  }
}

// ─── Skills Widget ─────────────────────────────────────────────
class _SkillsWidget extends StatelessWidget {
  const _SkillsWidget();

  static const _skills = [
    ('Flutter', 0xFF6C63FF, '🚀'),
    ('Dart',    0xFF00BFA5, '🎯'),
    ('Firebase',0xFFFF6584, '🔥'),
    ('Git',     0xFFFF9800, '🌿'),
    ('Figma',   0xFFE91E63, '🎨'),
    ('Android', 0xFF4CAF50, '🤖'),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(left: 4, bottom: 14),
          child: Text(
            'SKILLS',
            style: TextStyle(
              fontSize: 11,
              color: Colors.white38,
              letterSpacing: 2.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: _skills.map((s) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: Color(s.$2).withOpacity(0.15),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Color(s.$2).withOpacity(0.4)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(s.$3, style: const TextStyle(fontSize: 14)),
                  const SizedBox(width: 6),
                  Text(s.$1,
                      style: TextStyle(
                        fontSize: 13,
                        color: Color(s.$2),
                        fontWeight: FontWeight.w600,
                      )),
                ],
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

// ─── Footer Widget ─────────────────────────────────────────────
class _FooterWidget extends StatelessWidget {
  const _FooterWidget();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Divider(color: Colors.white12),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.flutter_dash, color: Color(0xFF6C63FF), size: 20),
            const SizedBox(width: 8),
            Text(
              'Built with Flutter  •  LAB 1',
              style: TextStyle(
                fontSize: 13,
                color: Colors.white.withOpacity(0.35),
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
