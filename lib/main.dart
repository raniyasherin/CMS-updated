

import 'package:cms/screen/bottom.dart';
import 'package:cms/screen/login.dart' show LoginPage;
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
      theme: ThemeData(primarySwatch: Colors.blue),
      home: SplashScreen(),
    );
  }
}






class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    checkLogin();
  }

  // Async function to check if user is logged in
  Future<void> checkLogin() async {
    String? token = await getToken();

    // Small delay to simulate splash screen loading
    await Future.delayed(Duration(seconds: 2));

    if (token != null && token.isNotEmpty) {
      // User is logged in → go to Home
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => ResponsiveScaffold()),
      );
    } else {
      // User not logged in → go to Login
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginPage()),
      );
    }
  }

  // Get token from SharedPreferences
  Future<String?> getToken() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString('token'); // 'token' is the key used during login
    } catch (e) {
      print('Error getting token: $e');
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: CircularProgressIndicator(), // Show loading while checking
      ),
    );
  }
}











// // import 'package:cms/screen/logindesignonly.dart';
// // import 'package:flutter/material.dart';
// // import 'package:flutter_screenutil/flutter_screenutil.dart';



// // void main() async {
// //   WidgetsFlutterBinding.ensureInitialized(); // needed for SharedPreferences or async
// //   runApp(MyApp());
// // }

// // class MyApp extends StatelessWidget {
// //   @override
// //   Widget build(BuildContext context) {
// //     return ScreenUtilInit(
// //       designSize: Size(360, 640),
// //       builder: (context, child) => MaterialApp(
// //         debugShowCheckedModeBanner: false,
//         title: 'CMS App',
//         theme: ThemeData(primarySwatch: Colors.blue),
//         home: LoginPage()
//       ),
//     );
//   }
// }
