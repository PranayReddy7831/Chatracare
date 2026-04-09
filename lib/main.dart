import 'package:flutter/material.dart';
import 'dart:async';
import 'staff_login.dart';
import 'student_login.dart';
import 'student_login.dart';
import 'staff_login.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ChathraCare',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF4F8EF7),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFFF0F4FF),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeOutBack);
    _controller.forward();

    Timer(const Duration(milliseconds: 4500), () {
      Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const RoleSelectionScreen())
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4FF),
      body: Center(
        child: FadeTransition(
            opacity: _animation,
            child: ScaleTransition(
              scale: _animation,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/chathracare logo (5).png',
                      width: 200,
                      height: 200,
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      "Smarter Care, Stronger Schools",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1D2B4F),
                        letterSpacing: 0.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      "Centralized student medical records for schools with secure access, proactive tracking, and faster decisions for nurses and parents",
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF8A94A6),
                        height: 1.4,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            )
        ),
      ),
    );
  }
}

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Expanded(
            flex: 55,
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(40),
                  bottomRight: Radius.circular(40),
                ),
                image: DecorationImage(
                  image: AssetImage('assets/hero_image.png'),
                  fit: BoxFit.cover,
                  alignment: Alignment.topCenter,
                ),
              ),
            ),
          ),
          Expanded(
            flex: 45,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Welcome to Chathracare",
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF1D2B4F),
                        ),
                      ),
                      SizedBox(height: 16),
                      Text(
                        "Choose your role",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Colors.black87,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        "Secure access for staff and students",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF8A94A6),
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      SizedBox(
                        width: double.infinity,
                        height: 54,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF4F8EF7),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(28),
                            ),
                            elevation: 0,
                          ),
                          onPressed: () {
                            Navigator.of(context).push(
                                MaterialPageRoute(builder: (_) => const StaffLoginScreen())
                            );
                          },
                          child: const Text(
                            "Nurse",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        height: 54,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFF8A00),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(28),
                            ),
                            elevation: 0,
                          ),
                          onPressed: () {
                            Navigator.of(context).push(
                                MaterialPageRoute(builder: (_) => const StudentLoginScreen())
                            );
                          },
                          child: const Text(
                            "Student",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _selectedIndex = 0;

  // 🎨 Color Palette
  static const Color primaryBlue = Color(0xFF4F8EF7);
  static const Color pageBg = Color(0xFFF0F4FF);
  static const Color white = Color(0xFFFFFFFF);
  static const Color textDark = Color(0xFF1D2B4F);
  static const Color textGrey = Color(0xFF8A94A6);
  static const Color cardBorder = Color(0xFFE8EEFF);
  static const Color rowDivider = Color(0xFFF0F4FF);

  // Metric box colors
  static const Color bmiBox = Color(0xFFFFF0F6);
  static const Color bmiBoxBorder = Color(0xFFFFB3D1);
  static const Color bmiColor = Color(0xFFD4537E);
  static const Color htBox = Color(0xFFF0FFF8);
  static const Color htBoxBorder = Color(0xFF7FDCB5);
  static const Color htColor = Color(0xFF1D9E75);
  static const Color wtBox = Color(0xFFFFF8F0);
  static const Color wtBoxBorder = Color(0xFFFFC89A);
  static const Color wtColor = Color(0xFFBA7517);

  final List<String> _titles = [
    'ChathraCare',
    'Current Report',
    'Past History',
    'Profile',
  ];

  late final List<Widget> _pages = [
    _buildHome(),
    _buildCurrentReport(),
    _buildPastHistory(),
    _buildProfile(),
  ];

  // ─────────────────────────────────────────────────
  // REUSABLE HELPERS
  // ─────────────────────────────────────────────────

  Widget _card(Widget child) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: white,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: cardBorder, width: 1.5),
    ),
    child: child,
  );

  Widget _sectionTitle(String title) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: const BoxDecoration(
            color: primaryBlue,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          title,
          style: const TextStyle(
            color: textDark,
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ),
  );

  Widget _infoRow(String label, Widget value) => Container(
    padding: const EdgeInsets.symmetric(vertical: 7),
    decoration: const BoxDecoration(
      border: Border(bottom: BorderSide(color: rowDivider, width: 1)),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: textGrey, fontSize: 11)),
        value,
      ],
    ),
  );

  Widget _valText(String t) => Text(
    t,
    style: const TextStyle(
      color: textDark,
      fontSize: 11,
      fontWeight: FontWeight.w600,
    ),
  );

  Widget _badge(String text, Color bg, Color fg) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(
      text,
      style: TextStyle(color: fg, fontSize: 10, fontWeight: FontWeight.bold),
    ),
  );

  Widget _good(String t) =>
      _badge(t, const Color(0xFFE8F8F0), const Color(0xFF1B7A4A));
  Widget _warn(String t) =>
      _badge(t, const Color(0xFFFFF3E0), const Color(0xFFB25E00));

  // ─────────────────────────────────────────────────
  // TAB 1 — HOME
  // ─────────────────────────────────────────────────
  Widget _buildHome() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: primaryBlue,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 27,
                  backgroundColor: white.withOpacity(0.25),
                  child: const Text(
                    'AK',
                    style: TextStyle(
                      color: white,
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Arjun Kumar',
                      style: TextStyle(
                        color: white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      'Class 10 - A  |  ID: CHT2024081',
                      style: TextStyle(
                        color: white.withOpacity(0.75),
                        fontSize: 10,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'Active Student',
                        style: TextStyle(
                          color: white,
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              _metricBox(
                'BMI',
                '21.4',
                'Normal',
                bmiBox,
                bmiBoxBorder,
                bmiColor,
              ),
              const SizedBox(width: 8),
              _metricBox('Height', '162', 'cm', htBox, htBoxBorder, htColor),
              const SizedBox(width: 8),
              _metricBox('Weight', '56', 'kg', wtBox, wtBoxBorder, wtColor),
            ],
          ),

          const SizedBox(height: 12),

          _card(
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _sectionTitle('Health Status'),
                _infoRow('Overall Status', _good('Healthy')),
                _infoRow('Nutritional Status', _good('Normal')),
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 7),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Last Screened',
                        style: TextStyle(color: textGrey, fontSize: 11),
                      ),
                      _valText('12 Jan 2025'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _metricBox(
      String label,
      String value,
      String unit,
      Color bg,
      Color border,
      Color color,
      ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: border, width: 1.5),
        ),
        child: Column(
          children: [
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 10,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(
                color: color,
                fontSize: 22,
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(unit, style: TextStyle(color: color, fontSize: 10)),
          ],
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────────
  // TAB 2 — CURRENT REPORT
  // ─────────────────────────────────────────────────
  Widget _buildCurrentReport() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _card(
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _sectionTitle('Anthropometry'),
                _infoRow('Height', _valText('162 cm')),
                _infoRow('Weight', _valText('56 kg')),
                _infoRow(
                  'BMI',
                  Row(children: [_valText('21.4  '), _good('Normal')]),
                ),
                _infoRow('Arm Circumference', _valText('24 cm')),
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 7),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Waist Circumference',
                        style: TextStyle(color: textGrey, fontSize: 11),
                      ),
                      _valText('68 cm'),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          _card(
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _sectionTitle('Screening Results'),
                _infoRow('Vision (Left)', _good('6/6 Normal')),
                _infoRow('Vision (Right)', _good('6/6 Normal')),
                _infoRow('Blood Pressure', _good('110/70 Normal')),
                _infoRow('Haemoglobin', _warn('11.2 g/dL  Low')),
                _infoRow('Dental', _good('No Issues')),
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 7),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Skin',
                        style: TextStyle(color: textGrey, fontSize: 11),
                      ),
                      _good('Healthy'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────────
  // TAB 3 — PAST HISTORY
  // ─────────────────────────────────────────────────
  Widget _buildPastHistory() {
    final history = [
      {
        'date': '12 Jan 2025',
        'title': 'Annual Screening',
        'summary': 'BMI 21.4 · Hb Low · BP Normal',
        'good': true,
        'status': 'Done',
      },
      {
        'date': '15 Mar 2024',
        'title': 'Mid-Year Check',
        'summary': 'BMI 20.8 · Vision Normal · BP Normal',
        'good': true,
        'status': 'Done',
      },
      {
        'date': '10 Jan 2024',
        'title': 'Annual Screening',
        'summary': 'BMI 20.1 · Dental Issue · Hb Normal',
        'good': false,
        'status': 'Follow-up',
      },
      {
        'date': '20 Feb 2023',
        'title': 'Annual Screening',
        'summary': 'BMI 19.4 · All Normal',
        'good': true,
        'status': 'Done',
      },
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: _card(
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionTitle('Past Medical History'),
            ...history.map(
                  (h) => Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: rowDivider, width: 1),
                  ),
                ),
                child: Row(
                  children: [
                    SizedBox(
                      width: 70,
                      child: Text(
                        h['date'] as String,
                        style: const TextStyle(color: textGrey, fontSize: 9),
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            h['title'] as String,
                            style: const TextStyle(
                              color: textDark,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            h['summary'] as String,
                            style: const TextStyle(
                              color: textGrey,
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                    ),
                    (h['good'] as bool)
                        ? _good(h['status'] as String)
                        : _warn(h['status'] as String),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────────
  // TAB 4 — PROFILE
  // ─────────────────────────────────────────────────
  Widget _buildProfile() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: _card(
        Column(
          children: [
            const CircleAvatar(
              radius: 34,
              backgroundColor: primaryBlue,
              child: Text(
                'AK',
                style: TextStyle(
                  color: white,
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Arjun Kumar',
              style: TextStyle(
                color: textDark,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 3),
            const Text(
              'ChathraCare Student',
              style: TextStyle(color: textGrey, fontSize: 11),
            ),
            const SizedBox(height: 16),
            _infoRow('Student ID', _valText('CHT2024081')),
            _infoRow('Class', _valText('10')),
            _infoRow('Section', _valText('A')),
            _infoRow('Father\'s Name', _valText('Suresh Kumar')),
            _infoRow(
              'Blood Group',
              const Text(
                'B+',
                style: TextStyle(
                  color: Color(0xFFE24B4A),
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            _infoRow('Date of Birth', _valText('14 Aug 2009')),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 7),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Contact',
                    style: TextStyle(color: textGrey, fontSize: 11),
                  ),
                  _valText('+91 98765 43210'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _onTabTapped(int index) => setState(() => _selectedIndex = index);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: pageBg,
      appBar: AppBar(
        backgroundColor: primaryBlue,
        elevation: 0,

        // ✅ YOUR LOGO — only this part changed
        leading: Padding(
          padding: const EdgeInsets.all(8),
          child: Image.asset('assets/logo.png', fit: BoxFit.contain),
        ),

        title: Text(
          _titles[_selectedIndex],
          style: const TextStyle(
            color: white,
            fontWeight: FontWeight.bold,
            fontSize: 17,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: white),
            onPressed: () {},
          ),
        ],
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onTabTapped,
        backgroundColor: white,
        selectedItemColor: primaryBlue,
        unselectedItemColor: textGrey,
        type: BottomNavigationBarType.fixed,
        elevation: 10,
        selectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 10,
        ),
        unselectedLabelStyle: const TextStyle(fontSize: 10),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.assignment_outlined),
            activeIcon: Icon(Icons.assignment),
            label: 'Report',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            activeIcon: Icon(Icons.history),
            label: 'History',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}