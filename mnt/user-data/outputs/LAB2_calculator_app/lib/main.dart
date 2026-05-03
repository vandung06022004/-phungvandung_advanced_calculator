import 'package:flutter/material.dart';

void main() {
  runApp(const FirstApp());
}

class FirstApp extends StatelessWidget {
  const FirstApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LAB 1 - First App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: const WelcomeScreen(),
    );
  }
}

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});
  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..forward();
    _fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeIn);
    _slide = Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1A1A2E), Color(0xFF16213E), Color(0xFF0F3460)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: FadeTransition(
              opacity: _fade,
              child: SlideTransition(
                position: _slide,
                child: Column(
                  children: [
                    _buildAvatar(),
                    const SizedBox(height: 32),
                    _buildProfileCard(),
                    const SizedBox(height: 20),
                    _buildInfoGrid(),
                    const SizedBox(height: 20),
                    _buildSkills(),
                    const SizedBox(height: 20),
                    _buildAbout(),
                    const SizedBox(height: 24),
                    _buildFooter(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAvatar() {
    return Column(
      children: [
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              colors: [Color(0xFF6C63FF), Color(0xFFFF6584), Color(0xFFEF8354)],
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF6C63FF).withOpacity(0.5),
                blurRadius: 30, spreadRadius: 4,
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(4),
            child: Container(
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFF1A1A2E),
              ),
              child: const Center(child: Text('👨‍💻', style: TextStyle(fontSize: 54))),
            ),
          ),
        ),
        const SizedBox(height: 14),
        const Text('WELCOME!',
            style: TextStyle(fontSize: 12, letterSpacing: 4,
                color: Color(0xFF9B8FFF), fontWeight: FontWeight.w700)),
      ],
    );
  }

  Widget _buildProfileCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.06),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Phung Van Dung',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: Colors.white)),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFF6C63FF), Color(0xFFFF6584)]),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text('Flutter Developer',
                style: TextStyle(fontSize: 12, color: Colors.white, fontWeight: FontWeight.w600)),
          ),
          const SizedBox(height: 20),
          const Divider(color: Colors.white12),
          const SizedBox(height: 16),
          _infoRow(Icons.badge_outlined,  'Student ID', '20231234'),
          const SizedBox(height: 12),
          _infoRow(Icons.school_outlined, 'University', 'FPT University'),
          const SizedBox(height: 12),
          _infoRow(Icons.class_outlined,  'Class',      'SE1800'),
          const SizedBox(height: 12),
          _infoRow(Icons.email_outlined,  'Email',      'dung.pv@fpt.edu.vn'),
          const SizedBox(height: 12),
          _infoRow(Icons.phone_outlined,  'Phone',      '0912 345 678'),
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Container(
          width: 38, height: 38,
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
            Text(label, style: const TextStyle(fontSize: 11, color: Colors.white38)),
            const SizedBox(height: 2),
            Text(value, style: const TextStyle(fontSize: 15, color: Colors.white, fontWeight: FontWeight.w600)),
          ],
        ),
      ],
    );
  }

  Widget _buildInfoGrid() {
    return Row(
      children: [
        Expanded(child: _statCard('Year', '3rd', Icons.calendar_today_outlined, const Color(0xFF6C63FF))),
        const SizedBox(width: 12),
        Expanded(child: _statCard('GPA', '3.5', Icons.star_outline, const Color(0xFFEF8354))),
        const SizedBox(width: 12),
        Expanded(child: _statCard('Projects', '12', Icons.folder_outlined, const Color(0xFF4ECDC4))),
      ],
    );
  }

  Widget _statCard(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.25)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 6),
          Text(value, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: color)),
          const SizedBox(height: 2),
          Text(label, style: const TextStyle(fontSize: 11, color: Colors.white38)),
        ],
      ),
    );
  }

  Widget _buildSkills() {
    final skills = [
      _SkillItem('Flutter',  0xFF6C63FF, ''),
      _SkillItem('Dart',     0xFF00BFA5, ''),
      _SkillItem('Firebase', 0xFFFF6584, ''),
      _SkillItem('Git',      0xFFFF9800, ''),
      _SkillItem('Figma',    0xFFE91E63, ''),
      _SkillItem('Android',  0xFF4CAF50, ''),
    ];
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('SKILLS',
              style: TextStyle(fontSize: 11, color: Colors.white38,
                  letterSpacing: 2.5, fontWeight: FontWeight.w700)),
          const SizedBox(height: 14),
          Wrap(
            spacing: 10, runSpacing: 10,
            children: skills.map((s) {
              final color = Color(s.colorValue);
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: color.withOpacity(0.35)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(s.emoji, style: const TextStyle(fontSize: 14)),
                    const SizedBox(width: 6),
                    Text(s.name,
                        style: TextStyle(fontSize: 13, color: color, fontWeight: FontWeight.w600)),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildAbout() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('ABOUT ME',
              style: TextStyle(fontSize: 11, color: Colors.white38,
                  letterSpacing: 2.5, fontWeight: FontWeight.w700)),
          SizedBox(height: 12),
          Text(
            'I am a 3rd-year Software Engineering student at FPT University. '
                'Passionate about mobile development with Flutter and building '
                'beautiful, user-friendly applications.',
            style: TextStyle(fontSize: 14, color: Colors.white70, height: 1.6),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.flutter_dash, color: Color(0xFF6C63FF), size: 18),
        const SizedBox(width: 8),
        Text('Built with Flutter  •  LAB 1',
            style: TextStyle(fontSize: 12,
                color: Colors.white.withOpacity(0.3), letterSpacing: 0.5)),
      ],
    );
  }
}

class _SkillItem {
  final String name;
  final int colorValue;
  final String emoji;
  const _SkillItem(this.name, this.colorValue, this.emoji);
}
