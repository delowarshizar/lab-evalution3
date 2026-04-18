import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1565C0),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          filled: true,
          fillColor: Colors.grey.shade50,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  _AppItem? _activeApp;
  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      HomePage(onOpenApp: _openApp),
      const ProfilePage(),
      const SettingsPage(),
    ];
  }

  void _openApp(_AppItem app) {
    setState(() => _activeApp = app);
  }

  void _changeTab(int index) {
    setState(() {
      _currentIndex = index;
      _activeApp = null;
    });
  }

  String get _title {
    if (_activeApp != null) return _activeApp!.label;
    if (_currentIndex == 0) return 'Dashboard';
    if (_currentIndex == 1) return 'Profile';
    return 'Settings';
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (_activeApp != null) {
          setState(() => _activeApp = null);
          return false;
        }
        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            _title,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          backgroundColor: const Color(0xFF1565C0),
          foregroundColor: Colors.white,
          leading: _activeApp != null
              ? IconButton(
                  onPressed: () => setState(() => _activeApp = null),
                  icon: const Icon(Icons.arrow_back),
                )
              : null,
        ),
        body: _activeApp?.page ?? _pages[_currentIndex],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: _changeTab,
          selectedItemColor: const Color(0xFF1565C0),
          unselectedItemColor: Colors.grey,
          showUnselectedLabels: true,
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'Profile',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings_outlined),
              activeIcon: Icon(Icons.settings),
              label: 'Settings',
            ),
          ],
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  final ValueChanged<_AppItem> onOpenApp;

  const HomePage({super.key, required this.onOpenApp});
  static const List<_AppItem> _apps = [
    _AppItem(
      label: 'App A',
      subtitle: 'Student Registration',
      icon: Icons.assignment_ind_outlined,
      color: Color(0xFF1565C0),
      page: AppAPage(),
    ),
    _AppItem(
      label: 'App B',
      subtitle: 'GFR Calculator',
      icon: Icons.health_and_safety_outlined,
      color: Color(0xFF00695C),
      page: AppBPage(),
    ),
    _AppItem(
      label: 'App C',
      subtitle: 'Placeholder',
      icon: Icons.widgets_outlined,
      color: Color(0xFF6A1B9A),
      page: AppCPage(),
    ),
    _AppItem(
      label: 'App D',
      subtitle: 'Placeholder',
      icon: Icons.star_outline,
      color: Color(0xFFAD1457),
      page: AppDPage(),
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF5F7FA),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Applications',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1A1A2E),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Tap any section to open',
              style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1.0,
                ),
                itemCount: _apps.length,
                itemBuilder: (context, index) {
                  final app = _apps[index];
                  return _AppGridCard(app: app, onOpen: onOpenApp);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AppItem {
  final String label;
  final String subtitle;
  final IconData icon;
  final Color color;
  final Widget page;
  const _AppItem({
    required this.label,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.page,
  });
}

class _AppGridCard extends StatelessWidget {
  final _AppItem app;
  final ValueChanged<_AppItem> onOpen;

  const _AppGridCard({required this.app, required this.onOpen});
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shadowColor: app.color.withOpacity(0.3),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => onOpen(app),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [app.color, app.color.withOpacity(0.75)],
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(app.icon, color: Colors.white, size: 28),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      app.label,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      app.subtitle,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.85),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF5F7FA),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 50,
              backgroundColor: const Color(0xFF1565C0),
              child: const Icon(Icons.person, size: 54, color: Colors.white),
            ),
            const SizedBox(height: 20),
            const Text(
              'Student Profile',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Manage your personal information',
              style: TextStyle(color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
    );
  }
}

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});
  @override
  Widget build(BuildContext context) {
    final items = [
      (Icons.notifications_outlined, 'Notifications'),
      (Icons.lock_outline, 'Privacy & Security'),
      (Icons.palette_outlined, 'Appearance'),
      (Icons.help_outline, 'Help & Support'),
      (Icons.info_outline, 'About'),
    ];
    return Container(
      color: const Color(0xFFF5F7FA),
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: items.map((item) {
          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            child: ListTile(
              leading: Icon(item.$1, color: const Color(0xFF1565C0)),
              title: Text(
                item.$2,
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
              trailing: const Icon(Icons.chevron_right, color: Colors.grey),
              onTap: () {},
            ),
          );
        }).toList(),
      ),
    );
  }
}

class AppAPage extends StatefulWidget {
  const AppAPage({super.key});
  @override
  State<AppAPage> createState() => _AppAPageState();
}

class _AppAPageState extends State<AppAPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _handleSubmit() {
    if (_formKey.currentState!.validate()) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Row(
            children: const [
              Icon(Icons.check_circle, color: Color(0xFF1565C0)),
              SizedBox(width: 8),
              Text('Registered!'),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _InfoRow(label: 'Name', value: _nameController.text),
              const SizedBox(height: 8),
              _InfoRow(label: 'Email', value: _emailController.text),
              const SizedBox(height: 8),
              _InfoRow(label: 'Phone', value: _phoneController.text),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _formKey.currentState!.reset();
                _nameController.clear();
                _emailController.clear();
                _phoneController.clear();
              },
              child: const Text('Close'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF5F7FA),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF1565C0), Color(0xFF42A5F5)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.assignment_ind, color: Colors.white, size: 36),
                    SizedBox(height: 10),
                    Text(
                      'Student Registration',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Fill in your details below',
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              const _FieldLabel(text: 'Full Name'),
              const SizedBox(height: 8),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  hintText: 'e.g. John Doe',
                  prefixIcon: Icon(Icons.person_outline),
                ),
                textInputAction: TextInputAction.next,
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Full name is required'
                    : null,
              ),
              const SizedBox(height: 20),
              const _FieldLabel(text: 'Email'),
              const SizedBox(height: 8),
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(
                  hintText: 'e.g. john@example.com',
                  prefixIcon: Icon(Icons.email_outlined),
                ),
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Email is required';
                  if (!v.contains('@')) return 'Enter a valid email';
                  return null;
                },
              ),
              const SizedBox(height: 20),
              const _FieldLabel(text: 'Phone Number'),
              const SizedBox(height: 8),
              TextFormField(
                controller: _phoneController,
                decoration: const InputDecoration(
                  hintText: 'e.g. 01XXXXXXXXX',
                  prefixIcon: Icon(Icons.phone_outlined),
                ),
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.done,
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Phone is required';
                  if (v.trim().length < 7) return 'Enter a valid phone number';
                  return null;
                },
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: _handleSubmit,
                icon: const Icon(Icons.send_rounded),
                label: const Text(
                  'Submit Registration',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1565C0),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  final String text;
  const _FieldLabel({required this.text});
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 14,
        color: Color(0xFF1A1A2E),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  const _InfoRow({required this.label, required this.value});
  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: const TextStyle(color: Colors.black87, fontSize: 14),
        children: [
          TextSpan(
            text: '$label: ',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          TextSpan(text: value),
        ],
      ),
    );
  }
}

class AppBPage extends StatefulWidget {
  const AppBPage({super.key});
  @override
  State<AppBPage> createState() => _AppBPageState();
}

class _AppBPageState extends State<AppBPage> {
  final _ageController = TextEditingController();
  final _weightController = TextEditingController();
  final _creatinineController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  double? _gfrResult;
  String _interpretation = '';
  @override
  void dispose() {
    _ageController.dispose();
    _weightController.dispose();
    _creatinineController.dispose();
    super.dispose();
  }

  void _calculate() {
    if (_formKey.currentState!.validate()) {
      final age = double.parse(_ageController.text);
      final weight = double.parse(_weightController.text);
      final creatinine = double.parse(_creatinineController.text);
      final gfr = ((140 - age) * weight) / (72 * creatinine);
      String interpretation;
      if (gfr >= 90) {
        interpretation = 'Normal kidney function';
      } else if (gfr >= 60) {
        interpretation = 'Mildly decreased (Stage 2 CKD)';
      } else if (gfr >= 30) {
        interpretation = 'Moderately decreased (Stage 3 CKD)';
      } else if (gfr >= 15) {
        interpretation = 'Severely decreased (Stage 4 CKD)';
      } else {
        interpretation = 'Kidney failure (Stage 5 CKD)';
      }
      setState(() {
        _gfrResult = gfr;
        _interpretation = interpretation;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('GFR calculated: ${gfr.toStringAsFixed(2)} mL/min'),
          backgroundColor: const Color(0xFF00695C),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
    }
  }

  Color get _resultColor {
    if (_gfrResult == null) return Colors.grey;
    if (_gfrResult! >= 90) return const Color(0xFF2E7D32);
    if (_gfrResult! >= 60) return const Color(0xFFF57F17);
    if (_gfrResult! >= 30) return const Color(0xFFE65100);
    return const Color(0xFFC62828);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF5F7FA),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF00695C), Color(0xFF4DB6AC)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.health_and_safety,
                      color: Colors.white,
                      size: 36,
                    ),
                    SizedBox(height: 10),
                    Text(
                      'GFR Calculator',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Cockcroft-Gault Formula (male)',
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F5E9),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFF00695C), width: 1),
                ),
                child: const Text(
                  'Formula: GFR = ((140 − Age) × Weight) ÷ (72 × Serum Creatinine)',
                  style: TextStyle(
                    fontSize: 12,
                    color: Color(0xFF00695C),
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 24),
              const _FieldLabel(text: 'Age (years)'),
              const SizedBox(height: 8),
              TextFormField(
                controller: _ageController,
                decoration: const InputDecoration(
                  hintText: 'e.g. 45',
                  prefixIcon: Icon(Icons.cake_outlined),
                  suffixText: 'yrs',
                ),
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.next,
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Age is required';
                  final n = double.tryParse(v);
                  if (n == null || n <= 0 || n > 120) return 'Enter valid age';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              const _FieldLabel(text: 'Weight (kg)'),
              const SizedBox(height: 8),
              TextFormField(
                controller: _weightController,
                decoration: const InputDecoration(
                  hintText: 'e.g. 70',
                  prefixIcon: Icon(Icons.monitor_weight_outlined),
                  suffixText: 'kg',
                ),
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.next,
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Weight is required';
                  final n = double.tryParse(v);
                  if (n == null || n <= 0) return 'Enter valid weight';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              const _FieldLabel(text: 'Serum Creatinine (mg/dL)'),
              const SizedBox(height: 8),
              TextFormField(
                controller: _creatinineController,
                decoration: const InputDecoration(
                  hintText: 'e.g. 1.2',
                  prefixIcon: Icon(Icons.biotech_outlined),
                  suffixText: 'mg/dL',
                ),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                textInputAction: TextInputAction.done,
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Creatinine is required';
                  final n = double.tryParse(v);
                  if (n == null || n <= 0) return 'Enter valid creatinine';
                  return null;
                },
              ),
              const SizedBox(height: 28),
              ElevatedButton.icon(
                onPressed: _calculate,
                icon: const Icon(Icons.calculate_rounded),
                label: const Text(
                  'Calculate GFR',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00695C),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
              if (_gfrResult != null) ...[
                const SizedBox(height: 28),
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: _resultColor.withOpacity(0.15),
                        blurRadius: 16,
                        offset: const Offset(0, 4),
                      ),
                    ],
                    border: Border.all(color: _resultColor, width: 2),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'Estimated GFR',
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _gfrResult!.toStringAsFixed(2),
                        style: TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: _resultColor,
                        ),
                      ),
                      Text(
                        'mL/min/1.73m²',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      const Divider(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.info_outline,
                            color: _resultColor,
                            size: 18,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            _interpretation,
                            style: TextStyle(
                              color: _resultColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class AppCPage extends StatelessWidget {
  const AppCPage({super.key});
  @override
  Widget build(BuildContext context) {
    return _PlaceholderPage(
      title: 'App C',
      message: 'Welcome to App C',
      color: const Color(0xFF6A1B9A),
      icon: Icons.widgets_rounded,
    );
  }
}

class AppDPage extends StatelessWidget {
  const AppDPage({super.key});
  @override
  Widget build(BuildContext context) {
    return _PlaceholderPage(
      title: 'App D',
      message: 'Welcome to App D',
      color: const Color(0xFFAD1457),
      icon: Icons.star_rounded,
    );
  }
}

class _PlaceholderPage extends StatelessWidget {
  final String title;
  final String message;
  final Color color;
  final IconData icon;
  const _PlaceholderPage({
    required this.title,
    required this.message,
    required this.color,
    required this.icon,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF5F7FA),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 72, color: color),
            ),
            const SizedBox(height: 28),
            Text(
              message,
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'This page is under construction',
              style: TextStyle(fontSize: 15, color: Colors.grey.shade500),
            ),
            const SizedBox(height: 32),
            OutlinedButton.icon(
              onPressed: null,
              icon: const Icon(Icons.arrow_back),
              label: const Text('Use Top Back Button'),
              style: OutlinedButton.styleFrom(
                foregroundColor: color,
                side: BorderSide(color: color),
                padding: const EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: 24,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
