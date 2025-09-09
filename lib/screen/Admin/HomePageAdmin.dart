
import 'dart:ui';
import 'package:cms/screen/Settings.dart';
import 'package:cms/screen/Admin/customer_list.dart';
import 'package:cms/screen/User/userhome.dart';
import 'package:cms/screen/report.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../services/auth_service.dart';
import '../LoginPage.dart';

class ResponsiveAdminScaffold extends StatefulWidget {
  @override
  _ResponsiveAdminScaffoldState createState() =>
      _ResponsiveAdminScaffoldState();
}

class _ResponsiveAdminScaffoldState extends State<ResponsiveAdminScaffold> {
  int _selectedIndex = 0;
  String userName = '';
  AuthService authService = AuthService();

  // Pages to show on the right content area
  final List<Widget> _pages = [
    UserHomePage(), // Dashboard
    CustomerListScreen(),
    ReportScreen(),
    Settings(),
  ];

  final List<String> _titles = ['Dashboard', 'Customers', 'Report', 'Settings'];

  @override
  void initState() {
    super.initState();
    loadUser();
  }

  void loadUser() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      userName = prefs.getString('userName') ?? 'User Name';
    });
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void logoutAndDeleteUser() async {
    try {
      bool success = await authService.deleteUser();
      final prefs = await SharedPreferences.getInstance();

      if (!success) {
        await prefs.clear();
      }

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => LoginPage()),
        (route) => false,
      );
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error during logout')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth > 900;

    return Scaffold(
      body:
          isDesktop
              ? Row(
                children: [
                  // Sidebar with gradient
                  Container(
                    width: 220,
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
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(20),
                        bottomRight: Radius.circular(20),
                      ),
                    ),
                    child: Column(
                      children: [
                        SizedBox(height: 40),
                        CircleAvatar(
                          radius: 40,
                          backgroundColor: Colors.white38,
                          child: Text(
                            userName.isNotEmpty ? userName[0] : 'U',
                            style: TextStyle(color: Colors.white, fontSize: 24),
                          ),
                        ),
                        SizedBox(height: 12),
                        Text(
                          userName,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 30),
                        Expanded(
                          child: Column(
                            children: List.generate(_pages.length, (i) {
                              bool selected = _selectedIndex == i;
                              IconData icon;
                              switch (i) {
                                case 0:
                                  icon = Icons.dashboard;
                                  break;
                                case 1:
                                  icon = Icons.people;
                                  break;
                                case 2:
                                  icon = Icons.bar_chart;
                                  break;
                                case 3:
                                  icon = Icons.settings;
                                  break;
                                default:
                                  icon = Icons.help;
                              }
                              return GestureDetector(
                                onTap: () => _onItemTapped(i),
                                child: Container(
                                  margin: EdgeInsets.symmetric(
                                    vertical: 8,
                                    horizontal: 12,
                                  ),
                                  padding: EdgeInsets.symmetric(
                                    vertical: 12,
                                    horizontal: 16,
                                  ),
                                  decoration: BoxDecoration(
                                    color:
                                        selected
                                            ? Colors.white.withOpacity(0.1)
                                            : Colors.transparent,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(
                                        icon,
                                        color: Colors.teal.shade200,
                                        size: 28,
                                      ),
                                      SizedBox(width: 12),
                                      Text(
                                        _titles[i],
                                        style: TextStyle(
                                          color: Colors.teal.shade200,
                                          fontWeight:
                                              selected
                                                  ? FontWeight.bold
                                                  : FontWeight.normal,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }),
                          ),
                        ),
                        Divider(color: Colors.white30),
                        ListTile(
                          leading: Icon(Icons.logout, color: Colors.white30),
                          title: Text(
                            'Logout',
                            style: TextStyle(color: Colors.white30),
                          ),
                          onTap: logoutAndDeleteUser,
                        ),
                        SizedBox(height: 20),
                      ],
                    ),
                  ),

                  // Right content with blended gradient
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Color.fromARGB(255, 4, 74, 67).withOpacity(0.1),
                            Color.fromARGB(255, 3, 41, 46).withOpacity(0.05),
                            Color.fromARGB(255, 167, 164, 10).withOpacity(0.05),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: _pages[_selectedIndex],
                    ),
                  ),
                ],
              )
              : Scaffold(
                body: _pages[_selectedIndex],
                bottomNavigationBar: BottomNavigationBar(
                  currentIndex: _selectedIndex,
                  onTap: _onItemTapped,
                  selectedItemColor: Colors.teal.shade800,
                  unselectedItemColor: Colors.teal.shade400,
                  type: BottomNavigationBarType.fixed,
                  backgroundColor: Colors.white,
                  items: const [
                    BottomNavigationBarItem(
                      icon: Icon(Icons.dashboard),
                      label: 'Dashboard',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.people),
                      label: 'Customers',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.bar_chart),
                      label: 'Report',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.settings),
                      label: 'Settings',
                    ),
                  ],
                ),
              ),
    );
  }
}


