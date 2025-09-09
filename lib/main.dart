import 'package:cms/SplashScreen.dart';
import 'package:cms/screen/Admin/adminBottom.dart';
import 'package:cms/screen/bottom.dart';
import 'package:cms/screen/User/userBottom.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CMS App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      home: SplashScreen(userName: '', userId: 0, userRole: ''),
    );
  }
}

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
      MaterialPageRoute(builder: (_) => ResponsiveAdminScaffold()),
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
            ),
      ),
    );
  }
}
