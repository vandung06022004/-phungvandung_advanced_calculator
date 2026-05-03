import 'package:flutter/material.dart';

void main() {
  runApp(const FirstApp());
}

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

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> with TickerProviderStateMixin {
  late final AnimationController _fadeCtrl;
  late final AnimationController _slideCtrl;
  late final Animation<double> _fadeAnim;
  late final Animation<Offset> _slideAnim;
  late final Animation<double> _cardFade;

  @override
  void initState() {
    super.initState();
    _fadeCtrl = AnimationController(duration: const Duration(milliseconds: 900), vsync: this)..forward();
    _fadeAnim = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeIn);
    _slideCtrl = AnimationController(duration: const Duration(milliseconds: 800), vsync: this);
    _slideAnim = Tween<Offset>(begin: const Offset(0, 0.35), end: Offset.zero).animate(CurvedAnimation(parent: _slideCtrl, curve: Curves.easeOutCubic));
    _cardFade = CurvedAnimation(parent: _slideCtrl, curve: Curves.easeIn);
    Future.delayed(const Duration(milliseconds: 400), () { if (mounted) _slideCtrl.forward(); });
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
        width: double.infinity, // Đảm bảo chiếm hết chiều rộng
        height: double.infinity, // Đảm bảo chiếm hết chiều cao
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1A1A2E), Color(0xFF16213E), Color(0xFF0F3460)],
          ),
        ),
        child: SafeArea(
          child: Center( // Căn giữa toàn bộ nội dung
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 40),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const _AvatarWidget(),
                  const SizedBox(height: 28),
                  SlideTransition(
                    position: _slideAnim,
                    child: FadeTransition(opacity: _cardFade, child: const _BusinessCard()),
                  ),
                  const SizedBox(height: 28),
                  const _FooterWidget(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AvatarWidget extends StatelessWidget {
  const _AvatarWidget();
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(4),
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(colors: [Color(0xFF6C63FF), Color(0xFFFF6584)]),
          ),
          child: Container(
            width: 110, height: 110,
            decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFF1A1A2E)),
            child: const Center(child: Text('👨‍💻', style: TextStyle(fontSize: 52))),
          ),
        ),
        const SizedBox(height: 16),
        const Text('Welcome!', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
      ],
    );
  }
}

class _BusinessCard extends StatelessWidget {
  const _BusinessCard();
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity, // Chiếm hết chiều rộng có sẵn
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: const Column(
        children: [
          Text(
            'Phung Van Dung', // Cập nhật tên
            style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(
            'ID: 20231234', 
            style: TextStyle(color: Colors.white70, fontSize: 16),
          ),
          SizedBox(height: 12),
          Text(
            'Flutter Developer', 
            style: TextStyle(color: Color(0xFF9B8FFF), fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class _FooterWidget extends StatelessWidget {
  const _FooterWidget();
  @override
  Widget build(BuildContext context) {
    return const Text(
      'Built with Flutter  •  LAB 2', 
      style: TextStyle(color: Colors.white38, fontSize: 12),
    );
  }
}
