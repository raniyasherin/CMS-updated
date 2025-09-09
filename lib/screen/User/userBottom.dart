import 'dart:ui';
import 'package:cms/screen/LoginPage.dart';
import 'package:cms/screen/report.dart';
import 'package:cms/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:cms/screen/User/userhome.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'usercustlist.dart';
import 'usereditprofile.dart';
import '../Settings.dart';

class UserBottom extends StatefulWidget {
  final String userName;
  final int userId;
  final String userRole;

  const UserBottom({
    Key? key,
    required this.userName,
    required this.userId,
    required this.userRole,
  }) : super(key: key);

  @override
  _UserBottomState createState() => _UserBottomState();
}

class _UserBottomState extends State<UserBottom> {
   int _selectedIndex = 0;
  String userName = '';
  AuthService authService = AuthService();

  final List<Widget> _pages = [

  UserHomePage(),
    UserCustomerListScreen(),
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

  void logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => LoginPage()),
      (route) => false, // this keeps no previous routes
    );
  }


  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth > 900;

    // return ValueListenableBuilder<ThemeMode>(
    //   valueListenable: themeNotifier,
    //   builder: (_, mode, __) {
    //     final isDark = mode == ThemeMode.dark;
    return Scaffold(
      body:
          isDesktop
              ? Row(
                children: [
                  // Sidebar
                  Container(
                    width: 220,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Color.fromARGB(255, 4, 74, 67),
                          Color.fromARGB(255, 3, 41, 46),
                          // Color.fromARGB(255, 167, 164, 10),
                        ],
                        begin: Alignment.bottomLeft,
                        end: Alignment.topRight,
                      ),
                    ),
                    child: Column(
                      children: [
                        SizedBox(height: 40),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context)=> EditProfilePage()));
                          },
                          child: CircleAvatar(
                            radius: 40,
                            backgroundColor: Colors.white38,
                            child: Text(
                              userName.isNotEmpty ? userName[0] : 'U',
                              style: TextStyle(color: Colors.white, fontSize: 24),
                            ),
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
                          leading: Icon(
                            Icons.logout,
                            color: Colors.teal.shade200,
                          ),
                          title: Text(
                            'Logout',
                            style: TextStyle(color: Colors.teal.shade200),
                          ),
                          onTap: logout,
                        ),
                        SizedBox(height: 20),
                        // Theme toggle
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Text(
                            //   isDark ? "Dark Mode" : "Light Mode",
                            //   style: TextStyle(color: Colors.white),
                            // ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Expanded(child: _pages[_selectedIndex]),
                ],
              )
              // desktop
              : Scaffold(
                extendBody: true, // lets the gradient show behind the nav bar
                body: _pages[_selectedIndex],

            bottomNavigationBar: (_selectedIndex == 2) // index of CustomerList
    ? null
    : Container(
                 
                  child: BottomNavigationBar(
                    backgroundColor:
                        Colors.transparent, // transparent background
                    elevation: 0, // remove shadow
                    currentIndex: _selectedIndex,
                    onTap: _onItemTapped,
                    selectedItemColor: Colors.teal.shade200,
                    unselectedItemColor: Colors.teal.shade100,
                    type: BottomNavigationBarType.fixed,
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
              ),
    );
  }
}
