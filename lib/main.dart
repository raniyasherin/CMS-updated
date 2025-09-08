import 'package:cms/screen/bottom.dart';
import 'package:cms/screen/login.dart';
import 'package:cms/screen/userBottom.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isDarkMode = false;

  @override
  void initState() {
    super.initState();
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _isDarkMode = prefs.getBool('isDarkMode') ?? false;
    });
  }

  Future<void> _saveTheme(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool('isDarkMode', value);
  }

  void toggleTheme() {
    setState(() {
      _isDarkMode = !_isDarkMode;
    });
    _saveTheme(_isDarkMode);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CMS App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: SplashScreen(
        toggleTheme: toggleTheme, // ✅ real function
        isDarkMode: _isDarkMode, // ✅ real bool
      ),
    );
  }
}

// Splash Screen
class SplashScreen extends StatefulWidget {
  final VoidCallback toggleTheme;
  final bool isDarkMode; // ✅ add this
  SplashScreen({required this.toggleTheme, required this.isDarkMode});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkLogin();
  }

  Future<void> _checkLogin() async {
    final prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');
    String? role = prefs.getString('userRole');
    String? userName = prefs.getString('userName');
    int? userId = prefs.getInt('userId');

    await Future.delayed(Duration(seconds: 2)); // simulate splash delay

    if (token != null && token.isNotEmpty) {
      if (role == 'admin') {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => ResponsiveScaffold()),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder:
                (_) => UserBottom(
                  userName: userName ?? '',
                  userId: userId ?? 0,
                  userRole: role ?? 'user',
                  toggleTheme: widget.toggleTheme, // ✅ from MyApp
                  isDarkMode: widget.isDarkMode, // ✅ from MyApp
                ),
          ),
        );
      }
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => LoginPage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}

// Example login/signup handler (call this after successful login/signup)
Future<void> handleLoginOrSignup(
  BuildContext context,
  Map<String, dynamic> response,
) async {
  final prefs = await SharedPreferences.getInstance();

  String token = response['token'];
  int userId = response['id'];
  String userName = response['name'];
  String userRole = response['role'];

  await prefs.setString('token', token);
  await prefs.setInt('userId', userId);
  await prefs.setString('userName', userName);
  await prefs.setString('userRole', userRole);

  if (userRole == 'admin') {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => ResponsiveScaffold()),
    );
  } else {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder:
            (_) => UserBottom(
              userName: userName,
              userId: userId,
              userRole: userRole,
              toggleTheme: () {
                print("Theme toggle");
              },
              isDarkMode: false, // just give default
            ),
      ),
    );
  }
}
