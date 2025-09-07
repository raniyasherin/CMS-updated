// responsive_scaffold.dart
import 'dart:ui';
import 'package:cms/screen/Settings.dart';
import 'package:cms/screen/customer_list.dart';
import 'package:cms/screen/home.dart';
import 'package:cms/screen/login.dart';
import 'package:cms/screen/report.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/auth_service.dart';


class ResponsiveScaffold extends StatefulWidget {
  @override
  _ResponsiveScaffoldState createState() => _ResponsiveScaffoldState();
}

class _ResponsiveScaffoldState extends State<ResponsiveScaffold> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    HomePage(),
    CustomerListScreen(),
    ReportScreen(),
    Settings(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  String userName = '';
  AuthService authService = AuthService();

  @override
  void initState() {
    super.initState();
    loadUser();
  }

  void loadUser() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      userName = prefs.getString('userName') ?? '';
    });
  }

  void logoutAndDeleteUser() async {
    try {
      bool success = await authService.deleteUser();
      if (success) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => LoginPage()),
          (route) => false,
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to delete user')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error during logout')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 800;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      extendBody: true,
      body: Container(
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color.fromARGB(150, 45, 180, 167), Color.fromARGB(134, 224, 68, 21)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: isDesktop
            ? Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24), // common border radius
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                    child: Container(
                      width: screenWidth * 0.9,
                      height: MediaQuery.of(context).size.height * 0.9,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color.fromARGB(150, 45, 180, 167), Color.fromARGB(134, 224, 68, 21)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.2),
                          width: 1.5,
                        ),
                      ),
                      child: Row(
                        children: [
                          // NavigationRail
                          Container(
                            width: 150,
                            child: Padding(
                              padding: const EdgeInsets.only(top: 40), // move icons down
                              child: NavigationRail(
                                useIndicator: false,
                                selectedIndex: _selectedIndex,
                                onDestinationSelected: _onItemTapped,
                                labelType: NavigationRailLabelType.all,
                                backgroundColor: Colors.transparent,
                                selectedIconTheme: IconThemeData(color: Colors.white, size: 28),
                                unselectedIconTheme: IconThemeData(color: Colors.white70, size: 24),
                                selectedLabelTextStyle: TextStyle(color: Colors.white, fontSize: 14),
                                unselectedLabelTextStyle: TextStyle(color: Colors.white70, fontSize: 12),
                                destinations: const [
                                  NavigationRailDestination(icon: Icon(Icons.dashboard), label: Text('Dashboard')),
                                  NavigationRailDestination(icon: Icon(Icons.people), label: Text('Customers')),
                                  NavigationRailDestination(icon: Icon(Icons.bar_chart), label: Text('Report')),
                                  NavigationRailDestination(icon: Icon(Icons.settings), label: Text('Settings')),
                                ],
                              ),
                            ),
                          ),

                          // Page content
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.all(16),
                              child: _pages[_selectedIndex],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              )
            : _pages[_selectedIndex],
      ),
      bottomNavigationBar: isDesktop
          ? null
          : ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: BottomNavigationBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                currentIndex: _selectedIndex,
                onTap: _onItemTapped,
                selectedItemColor: Colors.white,
                unselectedItemColor: Colors.white70,
                type: BottomNavigationBarType.fixed,
                items: const [
                  BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Dashboard'),
                  BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Customers'),
                  BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: 'Report'),
                  BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
                ],
              ),
            ),
    );
  }
}
