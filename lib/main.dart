import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomeShell(),
    );
  }
}

class HomeShell extends StatefulWidget {
  const HomeShell({Key? key}) : super(key: key);

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    MainPage(),
    SearchPage(),
    SettingsPage(),
    AccountPage(),
  ];

  @override
  Widget build(BuildContext context) {
    final Color iconColor = Colors.blue.shade700;
    final Color bgColor = Colors.blue.shade50;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: bgColor,
        body: _pages[_currentIndex],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (i) => setState(() => _currentIndex = i),
          type: BottomNavigationBarType.fixed,
          selectedItemColor: iconColor,
          unselectedItemColor: iconColor.withOpacity(0.5),
          backgroundColor: Colors.white,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'الصفحة الرئيسية'),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: 'البحث'),
            BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'الإعدادات'),
            BottomNavigationBarItem(icon: Icon(Icons.account_circle), label: 'الحساب'),
          ],
        ),
      ),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({Key? key}) : super(key: key);

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  final TextEditingController _firstCtrl = TextEditingController();
  final TextEditingController _secondCtrl = TextEditingController();

  void _copyText() {
    setState(() {
      _secondCtrl.text = _firstCtrl.text;
    });
  }

  @override
  void dispose() {
    _firstCtrl.dispose();
    _secondCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('الصفحة الرئيسية', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
            const SizedBox(height: 16),
            TextField(
              controller: _firstCtrl,
              decoration: const InputDecoration(border: OutlineInputBorder(), labelText: 'الحقل الأول'),
              textDirection: TextDirection.rtl,
            ),
            const SizedBox(height: 12),
            ElevatedButton(onPressed: _copyText, child: const Text('نسخ إلى الحقل الثاني')),
            const SizedBox(height: 12),
            TextField(
              controller: _secondCtrl,
              readOnly: true,
              decoration: const InputDecoration(border: OutlineInputBorder(), labelText: 'الحقل الثاني'),
              textDirection: TextDirection.rtl,
            ),
          ],
        ),
      ),
    );
  }
}

class SearchPage extends StatelessWidget {
  const SearchPage({Key? key}) : super(key: key);

  final List<String> _items = const [
    'عنصر 1',
    'عنصر 2',
    'عنصر 3',
    'عنصر 4',
    'عنصر 5',
    'عنصر 6',
    'عنصر 7',
    'عنصر 8',
    'عنصر 9',
    'عنصر 10',
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(12),
            child: Text('صفحة البحث', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _items.length,
              itemBuilder: (ctx, idx) {
                return ListTile(
                  leading: const Icon(Icons.label),
                  title: Text(_items[idx]),
                  subtitle: Text('وصف ${_items[idx]}'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class SettingsPage extends StatelessWidget {
  const SettingsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      child: Center(
        child: Text('صفحة الإعدادات', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      ),
    );
  }
}

class AccountPage extends StatelessWidget {
  const AccountPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      child: Center(
        child: Text('صفحة الحساب', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      ),
    );
  }
}