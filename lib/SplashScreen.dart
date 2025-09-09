import 'package:cms/screen/LoginPage.dart';
import 'package:cms/screen/Admin/adminBottom.dart';
import 'package:cms/screen/User/userBottom.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  final String userName;
  final int userId;
  final String userRole;

  const SplashScreen({
    Key? key,
    required this.userName,
    required this.userId,
    required this.userRole,
  }) : super(key: key);

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateNext();
  }

  Future<void> _navigateNext() async {
    final prefs = await SharedPreferences.getInstance();

    // Simulate splash delay
    await Future.delayed(Duration(seconds: 2));

 String? token = prefs.getString('token');
String? role = prefs.getString('userRole');
String userName = prefs.getString('userName') ?? '';
int userId = prefs.getInt('userId') ?? 0;  // <-- int, default 0

if (token == null || token.isEmpty) {
  Navigator.pushReplacement(
    context,
    MaterialPageRoute(builder: (_) => LoginPage()),
  );
} else {
  if (role == 'admin') {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => ResponsiveAdminScaffold()),
    );
  } else {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => UserBottom(
          userName: userName,
          userId: userId,
          userRole: role ?? '',
        ),
      ),
    );
  }
}

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color.fromARGB(255, 4, 74, 67),
              Color.fromARGB(255, 3, 41, 46),
              Color.fromARGB(255, 167, 164, 10),
            ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 60,
                backgroundColor: Colors.white.withOpacity(0.2),
                child: Icon(Icons.person, size: 70, color: Colors.white),
              ),
              SizedBox(height: 20),
              CircularProgressIndicator(color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }
}
