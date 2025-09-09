// import 'dart:ui';
// import 'package:cms/screen/login.dart';
// import 'package:cms/screen/userBottom.dart';
// import 'package:flutter/material.dart';
// import 'package:responsive_builder/responsive_builder.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import '../services/auth_service.dart';

// class SignUpPage extends StatefulWidget {
//   @override
//   _SignUpPageState createState() => _SignUpPageState();
// }

// class _SignUpPageState extends State<SignUpPage> {
//   final _formKey = GlobalKey<FormState>();
//   String name = '';
//   String email = '';
//   String password = '';
//   AuthService authService = AuthService();
//   bool isLoading = false;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Color(0xFF4DB6AC), Color(0xFFFF8A65)],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//         ),
//         child: Center(
//           child: ResponsiveBuilder(
//             builder: (context, sizingInformation) {
//               double cardWidth =
//                   sizingInformation.deviceScreenType == DeviceScreenType.desktop
//                       ? 450 // wider for desktop
//                       : 350; // smaller for mobile

//               double titleSize =
//                   sizingInformation.deviceScreenType == DeviceScreenType.desktop
//                       ? 32
//                       : 26;

//               return ClipRRect(
//                 borderRadius: BorderRadius.circular(24),
//                 child: BackdropFilter(
//                   filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
//                   child: Container(
//                     width: cardWidth,
//                     padding: EdgeInsets.all(24),
//                     margin: EdgeInsets.symmetric(horizontal: 24),
//                     decoration: BoxDecoration(
//                       color: Colors.white.withOpacity(0.15),
//                       borderRadius: BorderRadius.circular(24),
//                       border: Border.all(
//                         color: Colors.white.withOpacity(0.2),
//                         width: 1.5,
//                       ),
//                     ),
//                     child: Form(
//                       key: _formKey,
//                       child: SingleChildScrollView(
//                         child: Column(
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             Text(
//                               "Create Account ✨",
//                               style: TextStyle(
//                                 fontSize: titleSize,
//                                 fontWeight: FontWeight.bold,
//                                 color: Colors.white,
//                               ),
//                             ),
//                             SizedBox(height: 24),

//                             // Name field
//                             TextFormField(
//                               style: TextStyle(color: Colors.white),
//                               decoration: InputDecoration(
//                                 hintText: 'Name',
//                                 hintStyle: TextStyle(color: Colors.white70),
//                                 prefixIcon: Icon(
//                                   Icons.person,
//                                   color: Colors.white70,
//                                 ),
//                                 filled: true,
//                                 fillColor: Colors.white.withOpacity(0.1),
//                                 border: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(16),
//                                   borderSide: BorderSide.none,
//                                 ),
//                               ),
//                               onChanged: (val) => name = val,
//                               validator:
//                                   (val) =>
//                                       val!.isEmpty ? 'Enter your name' : null,
//                             ),
//                             SizedBox(height: 16),

//                             // Email field
//                             TextFormField(
//                               style: TextStyle(color: Colors.white),
//                               decoration: InputDecoration(
//                                 hintText: 'Email',
//                                 hintStyle: TextStyle(color: Colors.white70),
//                                 prefixIcon: Icon(
//                                   Icons.email,
//                                   color: Colors.white70,
//                                 ),
//                                 filled: true,
//                                 fillColor: Colors.white.withOpacity(0.1),
//                                 border: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(16),
//                                   borderSide: BorderSide.none,
//                                 ),
//                               ),
//                               onChanged: (val) => email = val,
//                               validator:
//                                   (val) => val!.isEmpty ? 'Enter email' : null,
//                             ),
//                             SizedBox(height: 16),

//                             // Password field
//                             TextFormField(
//                               style: TextStyle(color: Colors.white),
//                               obscureText: true,
//                               decoration: InputDecoration(
//                                 hintText: 'Password',
//                                 hintStyle: TextStyle(color: Colors.white70),
//                                 prefixIcon: Icon(
//                                   Icons.lock,
//                                   color: Colors.white70,
//                                 ),
//                                 filled: true,
//                                 fillColor: Colors.white.withOpacity(0.1),
//                                 border: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(16),
//                                   borderSide: BorderSide.none,
//                                 ),
//                               ),
//                               onChanged: (val) => password = val,
//                               validator:
//                                   (val) =>
//                                       val!.length < 6
//                                           ? 'Password must be at least 6 characters'
//                                           : null,
//                             ),
//                             SizedBox(height: 24),

//                             // Sign up button
//                             SizedBox(
//                               width: double.infinity,
//                               child: ElevatedButton(
//                                 style: ElevatedButton.styleFrom(
//                                   backgroundColor: Colors.white,
//                                   foregroundColor: Colors.black,
//                                   padding: EdgeInsets.symmetric(vertical: 14),
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(16),
//                                   ),
//                                   elevation: 0,
//                                 ),
//                                 child: Text(
//                                   "Sign Up",
//                                   style: TextStyle(
//                                     fontSize: 16,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                                 onPressed: () async {
//                                   if (_formKey.currentState!.validate()) {
//                                     bool success = await authService.register(
//                                       name,
//                                       email,
//                                       password,
//                                     );
//                                     if (success) {
//                                       // Save details locally
//                                       SharedPreferences prefs =
//                                           await SharedPreferences.getInstance();
//                                       await prefs.setString('name', name);
//                                       await prefs.setString('email', email);
//                                       // Navigate to previous page or home
//                                       Navigator.pop(context);
//                                     } else {
//                                       ScaffoldMessenger.of(
//                                         context,
//                                       ).showSnackBar(
//                                         SnackBar(
//                                           content: Text('Registration failed'),
//                                         ),
//                                       );
//                                     }
//                                   }
//                                 },
//                               ),
//                             ),
//                             SizedBox(height: 16),

//                             // Already have account? Login
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 Text(
//                                   "Already have an account? ",
//                                   style: TextStyle(color: Colors.white70),
//                                 ),
//                                 TextButton(
//                                   child: Text(
//                                     'Login',
//                                     style: TextStyle(
//                                       color: Colors.white,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                   onPressed: () {
//                                     Navigator.pushReplacement(
//                                       context,
//                                       MaterialPageRoute(
//                                         builder: (_) => LoginPage(),
//                                       ),
//                                     );
//                                   },
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               );
//             },
//           ),
//         ),
//       ),
//     );
//   }
// }




import 'package:cms/screen/LoginPage.dart';
import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/auth_service.dart';

class SignUpPage extends StatefulWidget {
  @override
  _SignUpPageState createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();
  String name = '';
  String email = '';
  String password = '';
  AuthService authService = AuthService();
  bool isLoading = false;

  Widget buildSignUpForm(double titleSize) {
    return Form(
      key: _formKey,
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Create Account",
              style: TextStyle(
                fontSize: titleSize,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 24),

            // Name field
            TextFormField(
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Name',
                hintStyle: TextStyle(color: Colors.white70),
                prefixIcon: Icon(Icons.person, color: Colors.white70),
                filled: true,
                fillColor: Colors.white.withOpacity(0.1),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (val) => name = val,
              validator: (val) => val!.isEmpty ? 'Enter your name' : null,
            ),
            SizedBox(height: 16),

            // Email field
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

            // Password field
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
              validator:
                  (val) =>
                      val!.length < 6
                          ? 'Password must be at least 6 characters'
                          : null,
            ),
             SizedBox(height: 24),
            // TextFormField(
            //   style: TextStyle(color: Colors.white),
            //   decoration: InputDecoration(
            //     hintText: 'Address',
            //     hintStyle: TextStyle(color: Colors.white70),
            //     prefixIcon: Icon(Icons.person, color: Colors.white70),
            //     filled: true,
            //     fillColor: Colors.white.withOpacity(0.1),
            //     border: OutlineInputBorder(
            //       borderRadius: BorderRadius.circular(16),
            //       borderSide: BorderSide.none,
            //     ),
            //   ),
            //   onChanged: (val) => name = val,
            //   validator: (val) => val!.isEmpty ? 'Enter your Address' : null,
            // ),
            // SizedBox(height: 24),
            // TextFormField(
            //   style: TextStyle(color: Colors.white),
            //   decoration: InputDecoration(
            //     hintText: 'Place',
            //     hintStyle: TextStyle(color: Colors.white70),
            //     prefixIcon: Icon(Icons.person, color: Colors.white70),
            //     filled: true,
            //     fillColor: Colors.white.withOpacity(0.1),
            //     border: OutlineInputBorder(
            //       borderRadius: BorderRadius.circular(16),
            //       borderSide: BorderSide.none,
            //     ),
            //   ),
            //   onChanged: (val) => name = val,
            //   validator: (val) => val!.isEmpty ? 'Enter your Plcae' : null,
            // ),
            // SizedBox(height: 24),
            // Sign up button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color.fromARGB(157, 255, 255, 255),
                  foregroundColor: Colors.black,
                  padding: EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  "Sign Up",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    bool success = await authService.register(
                      name,
                      email,
                      password,
                    );
                    if (success) {
                      // Save details locally
                      SharedPreferences prefs =
                          await SharedPreferences.getInstance();
                      await prefs.setString('name', name);
                      await prefs.setString('email', email);
                      // Navigate to previous page or home
                      Navigator.pop(context);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Registration failed')),
                      );
                    }
                  }
                },
              ),
            ),
            SizedBox(height: 16),

            // Already have account? Login
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Already have an account? ",
                  style: TextStyle(color: Colors.white70),
                ),
                TextButton(
                  child: Text(
                    'Login',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => LoginPage()),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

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
              double titleSize = isDesktop ? 32 : 26;

              if (!isDesktop) {
                // 📱 Mobile layout
                return Container(
                  width: cardWidth,
                  padding: EdgeInsets.all(24),
                  margin: EdgeInsets.symmetric(horizontal: 24),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.2),
                      width: 1.5,
                    ),
                  ),
                  child: buildSignUpForm(titleSize),
                );
              } else {
                // 💻 Desktop layout
                return Center(
                  child: Container(
                    width: cardWidth,
                    height: 600,
                    padding: EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.2),
                        width: 1.5,
                      ),
                    ),
                    child: Row(
                      children: [
                        // LEFT SIDE: Welcome text
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.all(24),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(height: 24),
                                Icon(
                                  Icons.person_add,
                                  size: 80,
                                  color: Colors.white70,
                                ),
                                Text(
                                  "Join Us ",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 36,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                SizedBox(height: 16),
                                Text(
                                  "Create your account and get started",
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

                        // RIGHT SIDE: Form inside transparent container
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: Colors.white.withOpacity(0.2),
                                width: 1.5,
                              ),
                            ),
                            child: buildSignUpForm(titleSize),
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
}
