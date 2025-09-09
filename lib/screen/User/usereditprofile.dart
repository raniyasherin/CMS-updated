import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../services/auth_service.dart';

class EditProfilePage extends StatefulWidget {
  @override
  _EditProfilePageState createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final _formKey = GlobalKey<FormState>();
  String name = '';
  String email = '';
  String password = '';
  bool isLoading = true;
  AuthService authService = AuthService();

  @override
  void initState() {
    super.initState();
    _loadUserData(); // fetch saved data
  }

  Future<void> _loadUserData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      name = prefs.getString('name') ?? '';
      email = prefs.getString('email') ?? '';
      isLoading = false;
    });
  }

  Future<void> _saveUserData(String name, String email) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('name', name);
    await prefs.setString('email', email);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: Colors.transparent,
        title: Text("Edit Profile"),
      ),
      body:
          isLoading
              ? Center(child: CircularProgressIndicator())
              : Container(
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
                      double cardWidth =
                          sizingInformation.deviceScreenType ==
                                  DeviceScreenType.desktop
                              ? 450
                              : 350;

                      double titleSize =
                          sizingInformation.deviceScreenType ==
                                  DeviceScreenType.desktop
                              ? 32
                              : 26;

                      return ClipRRect(
                        borderRadius: BorderRadius.circular(24),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                          child: Container(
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
                            child: Form(
                              key: _formKey,
                              child: SingleChildScrollView(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    // Text(
                                    //   "Edit Profile ✨",
                                    //   style: TextStyle(
                                    //     fontSize: titleSize,
                                    //     fontWeight: FontWeight.bold,
                                    //     color: Colors.white,
                                    //   ),
                                    // ),
                                    // SizedBox(height: 24),

                                    // Name field
                                    TextFormField(
                                      style: TextStyle(color: Colors.white),
                                      initialValue: name,
                                      decoration: InputDecoration(
                                        hintText: 'Name',
                                        hintStyle: TextStyle(
                                          color: Colors.white70,
                                        ),
                                        prefixIcon: Icon(
                                          Icons.person,
                                          color: Colors.white70,
                                        ),
                                        filled: true,
                                        fillColor: Colors.white.withOpacity(
                                          0.1,
                                        ),
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                          borderSide: BorderSide.none,
                                        ),
                                      ),
                                      onChanged: (val) => name = val,
                                      validator:
                                          (val) =>
                                              val!.isEmpty
                                                  ? 'Enter your name'
                                                  : null,
                                    ),
                                    SizedBox(height: 16),

                                    // Email field
                                    TextFormField(
                                      style: TextStyle(color: Colors.white),
                                      initialValue: email,
                                      decoration: InputDecoration(
                                        hintText: 'Email',
                                        hintStyle: TextStyle(
                                          color: Colors.white70,
                                        ),
                                        prefixIcon: Icon(
                                          Icons.email,
                                          color: Colors.white70,
                                        ),
                                        filled: true,
                                        fillColor: Colors.white.withOpacity(
                                          0.1,
                                        ),
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                          borderSide: BorderSide.none,
                                        ),
                                      ),
                                      onChanged: (val) => email = val,
                                      validator:
                                          (val) =>
                                              val!.isEmpty
                                                  ? 'Enter email'
                                                  : null,
                                    ),
                                    SizedBox(height: 16),

                                    // Password field (optional)
                                    TextFormField(
                                      style: TextStyle(color: Colors.white),
                                      obscureText: true,
                                      decoration: InputDecoration(
                                        hintText: 'New Password (optional)',
                                        hintStyle: TextStyle(
                                          color: Colors.white70,
                                        ),
                                        prefixIcon: Icon(
                                          Icons.lock,
                                          color: Colors.white70,
                                        ),
                                        filled: true,
                                        fillColor: Colors.white.withOpacity(
                                          0.1,
                                        ),
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                          borderSide: BorderSide.none,
                                        ),
                                      ),
                                      onChanged: (val) => password = val,
                                      validator: (val) {
                                        if (val != null &&
                                            val.isNotEmpty &&
                                            val.length < 6) {
                                          return 'Password must be at least 6 characters';
                                        }
                                        return null;
                                      },
                                    ),
                                    SizedBox(height: 24),
                                    TextFormField(
                                      style: TextStyle(color: Colors.white),
                                      initialValue: name,
                                      decoration: InputDecoration(
                                        hintText: 'Place',
                                        hintStyle: TextStyle(
                                          color: Colors.white70,
                                        ),
                                        prefixIcon: Icon(
                                          Icons.person,
                                          color: Colors.white70,
                                        ),
                                        filled: true,
                                        fillColor: Colors.white.withOpacity(
                                          0.1,
                                        ),
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                          borderSide: BorderSide.none,
                                        ),
                                      ),
                                      onChanged: (val) => name = val,
                                      validator:
                                          (val) =>
                                              val!.isEmpty
                                                  ? 'Enter your name'
                                                  : null,
                                    ),
                                    SizedBox(height: 24,),
                                    TextFormField(
                                      style: TextStyle(color: Colors.white),
                                      initialValue: name,
                                      decoration: InputDecoration(
                                        hintText: 'Address',
                                        hintStyle: TextStyle(
                                          color: Colors.white70,
                                        ),
                                        prefixIcon: Icon(
                                          Icons.person,
                                          color: Colors.white70,
                                        ),
                                        filled: true,
                                        fillColor: Colors.white.withOpacity(
                                          0.1,
                                        ),
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                          borderSide: BorderSide.none,
                                        ),
                                      ),
                                      onChanged: (val) => name = val,
                                      validator:
                                          (val) =>
                                              val!.isEmpty
                                                  ? 'Enter your name'
                                                  : null,
                                    ),
                                      SizedBox(height: 24),

                                    // Save button
                                    SizedBox(
                                      width: double.infinity,
                                      child: ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.white,
                                          foregroundColor: Colors.black,
                                          padding: EdgeInsets.symmetric(
                                            vertical: 14,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              16,
                                            ),
                                          ),
                                          elevation: 0,
                                        ),
                                        child: Text(
                                          "Save Changes",
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        onPressed: () {},
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
    );
  }
}
