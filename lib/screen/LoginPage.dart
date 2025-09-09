
import 'dart:ui';


import 'package:cms/screen/Admin/adminBottom.dart';
import 'package:cms/screen/bottom.dart';
import 'package:cms/screen/User/userBottom.dart';
import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/auth_service.dart';
import 'SignUp.dart';

class LoginPage extends StatefulWidget {
   
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  String email = '';
  String password = '';

  AuthService authService = AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 4, 74, 67),
              Color.fromARGB(255, 3, 41, 46),
              Color.fromARGB(255, 167, 164, 10),
            ],
            begin: Alignment.bottomLeft,
            end: Alignment.topRight,
          ),
        ),
        child: Center(
          child: ResponsiveBuilder(
            builder: (context, sizingInformation) {
              bool isDesktop =
                  sizingInformation.deviceScreenType ==
                  DeviceScreenType.desktop;
              double cardWidth = isDesktop ? 900 : 350;
              double titleSize = isDesktop ? 38 : 26;

              if (!isDesktop) {
            
                return Container(
                  width: cardWidth,
                  padding: EdgeInsets.all(24),
                  margin: EdgeInsets.symmetric(horizontal: 24),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15), // transparent white
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.2),
                      width: 1.5,
                    ),
                  ),
                  child: buildLoginForm(titleSize),
                );
              } else {
           
                return Center(
                  child: Container(
                    width: cardWidth,
                    height: 500,
                    padding: EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(
                        0.1,
                      ), // transparent background
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.2),
                        width: 1.5,
                      ),
                    ),
                    child: Row(
                      children: [
                      
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.all(24),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.account_circle,
                                  size: 80,
                                  color: Colors.white70,
                                ),
                                SizedBox(height: 24),
                                Text(
                                  "Welcome Back 👋",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 36,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                SizedBox(height: 16),
                                Text(
                                  "Sign in to continue to your dashboard",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        SizedBox(width: 24), 
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(
                                0.1,
                              ), // transparent box
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: Colors.white.withOpacity(0.2),
                                width: 1.5,
                              ),
                            ),
                            child: buildLoginForm(titleSize),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }
            },
          ),
        ),
      ),
    );
  }


  Widget buildLoginForm(double titleSize) {
    return Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (titleSize < 30) ...[
            // Only show title for mobile
            Text(
              "Welcome Back 👋",
              style: TextStyle(
                fontSize: titleSize,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 24),
          ],

          // Email TextField
          TextFormField(
            style: TextStyle(color: Colors.white),
            decoration: InputDecoration(
              hintText: 'Email',
              hintStyle: TextStyle(color: Colors.white70),
              prefixIcon: Icon(Icons.email, color: Colors.white70),
              filled: true,
              fillColor: Colors.white.withOpacity(0.1),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
            ),
            onChanged: (val) => email = val,
            validator: (val) => val!.isEmpty ? 'Enter email' : null,
          ),
          SizedBox(height: 16),

          // Password TextField
          TextFormField(
            style: TextStyle(color: Colors.white),
            obscureText: true,
            decoration: InputDecoration(
              hintText: 'Password',
              hintStyle: TextStyle(color: Colors.white70),
              prefixIcon: Icon(Icons.lock, color: Colors.white70),
              filled: true,
              fillColor: Colors.white.withOpacity(0.1),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
            ),
            onChanged: (val) => password = val,
            validator: (val) => val!.length < 6 ? 'Min 6 chars' : null,
          ),
          SizedBox(height: 24),

          // Login Button
          MouseRegion(
            cursor: SystemMouseCursors.click,
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color.fromARGB(157, 255, 255, 255),
                  foregroundColor: Colors.black,
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 5,
                ),
                child: Text(
                  "Login",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    bool success = await authService.login(email, password);
                    if (success) {
                      SharedPreferences prefs =
                          await SharedPreferences.getInstance();
                      final role = prefs.getString('userRole') ?? 'user';
                      final userName = prefs.getString('userName') ?? '';
                      final userId = prefs.getInt('userId') ?? 0;
                      final userRole = prefs.getString('userRole') ?? 'user';

                      if (role == 'admin') {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ResponsiveAdminScaffold(),
                          ),
                        );
                      } else {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder:
                                (_) => UserBottom(userName: '', userId: 0, userRole: '',)
                          ),
                        );
                      }
                    } else {
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text('Login failed')));
                    }
                  }
                },
              ),
            ),
          ),
          SizedBox(height: 16),

          // Sign Up link
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Don’t have an account? ",
                style: TextStyle(color: Colors.white70),
              ),
              TextButton(
                child: Text(
                  'Sign Up',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => SignUpPage()),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
