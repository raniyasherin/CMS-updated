// import 'dart:ui';
// import 'package:cms/screen/HomePageAdmin.dart';
// import 'package:flutter/material.dart';
// import 'package:cms/screen/customer_list.dart';
// import 'package:cms/screen/report.dart';
// import 'package:cms/screen/Settings.dart';

// class ResponsiveScaffold extends StatefulWidget {
//   @override
//   _ResponsiveScaffoldState createState() => _ResponsiveScaffoldState();
// }

// class _ResponsiveScaffoldState extends State<ResponsiveScaffold> {
//   int _selectedIndex = 0;

//   final List<Widget> _pages = [
//     UserHomePage(), // Admin home
//     // CustomerListScreen(), // Admin customer list
//     // ReportScreen(), // Admin reports
//     Settings(), // Admin settings
//   ];

//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final isDesktop = MediaQuery.of(context).size.width > 900;
//     final screenWidth = MediaQuery.of(context).size.width;

//     return Scaffold(
//       extendBody: true,
//       body: Container(
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Color(0xFF4DB6AC), Color(0xFFFF8A65)],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//         ),
//         child:
//             isDesktop
//                 ? Center(
//                   child: ClipRRect(
//                     borderRadius: BorderRadius.circular(24),
//                     child: BackdropFilter(
//                       filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
//                       child: Container(
//                         width: screenWidth * 0.9,
//                         height: MediaQuery.of(context).size.height * 0.9,
//                         decoration: BoxDecoration(
//                           gradient: LinearGradient(
//                             colors: [Color(0x804DB6AC), Color(0x80FF8A65)],
//                             begin: Alignment.topLeft,
//                             end: Alignment.bottomRight,
//                           ),
//                           borderRadius: BorderRadius.circular(24),
//                           border: Border.all(
//                             color: Colors.white.withOpacity(0.2),
//                             width: 1.5,
//                           ),
//                         ),
//                         child: Row(
//                           children: [
//                             // Desktop NavigationRail
//                             Container(
//                               width: 150,
//                               child: Padding(
//                                 padding: const EdgeInsets.only(top: 40),
//                                 child: NavigationRail(
//                                   selectedIndex: _selectedIndex,
//                                   onDestinationSelected: _onItemTapped,
//                                   labelType: NavigationRailLabelType.all,
//                                   backgroundColor: Colors.transparent,
//                                   selectedIconTheme: IconThemeData(
//                                     color: Colors.white,
//                                     size: 28,
//                                   ),
//                                   unselectedIconTheme: IconThemeData(
//                                     color: Colors.white70,
//                                     size: 24,
//                                   ),
//                                   selectedLabelTextStyle: TextStyle(
//                                     color: Colors.white,
//                                     fontSize: 14,
//                                   ),
//                                   unselectedLabelTextStyle: TextStyle(
//                                     color: Colors.white70,
//                                     fontSize: 12,
//                                   ),
//                                   destinations: const [
//                                     NavigationRailDestination(
//                                       icon: Icon(Icons.dashboard),
//                                       label: Text('Dashboard'),
//                                     ),
//                                     NavigationRailDestination(
//                                       icon: Icon(Icons.people),
//                                       label: Text('Customers'),
//                                     ),
//                                     NavigationRailDestination(
//                                       icon: Icon(Icons.bar_chart),
//                                       label: Text('Report'),
//                                     ),
//                                     NavigationRailDestination(
//                                       icon: Icon(Icons.settings),
//                                       label: Text('Settings'),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),

//                             // Page content
//                             Expanded(
//                               child: Padding(
//                                 padding: EdgeInsets.all(16),
//                                 child: _pages[_selectedIndex],
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                 )
//                 : _pages[_selectedIndex],
//       ),

//       // Mobile BottomNavigationBar
//       bottomNavigationBar:
//           isDesktop
//               ? null
//               : ClipRRect(
//                 borderRadius: BorderRadius.circular(24),
//                 child: BottomNavigationBar(
//                   backgroundColor: Colors.transparent,
//                   elevation: 0,
//                   currentIndex: _selectedIndex,
//                   onTap: _onItemTapped,
//                   selectedItemColor: Colors.white,
//                   unselectedItemColor: Colors.white70,
//                   type: BottomNavigationBarType.fixed,
//                   items: const [
//                     BottomNavigationBarItem(
//                       icon: Icon(Icons.dashboard),
//                       label: 'Dashboard',
//                     ),
//                     BottomNavigationBarItem(
//                       icon: Icon(Icons.people),
//                       label: 'Customers',
//                     ),
//                     BottomNavigationBarItem(
//                       icon: Icon(Icons.bar_chart),
//                       label: 'Report',
//                     ),
//                     BottomNavigationBarItem(
//                       icon: Icon(Icons.settings),
//                       label: 'Settings',
//                     ),
//                   ],
//                 ),
//               ),
//     );
//   }
// }







// import 'dart:ui';
// import 'package:cms/screen/User/usercustlist.dart';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'LoginPage.dart';


// class ResponsiveScaffold extends StatefulWidget {
//   @override
//   _ResponsiveScaffoldState createState() => _ResponsiveScaffoldState();
// }

// class _ResponsiveScaffoldState extends State<ResponsiveScaffold> {
//   int _selectedIndex = 0;
//   String userName = '';

//   final List<Widget> _pages = [
//     DashboardPage(),
//     UserCustomerListScreen(),
//     ReportScreen(),
//     SettingsScreen(),
//   ];

//   final List<String> _titles = [
//     'Dashboard',
//     'Customers',
//     'Report',
//     'Settings',
//   ];

//   @override
//   void initState() {
//     super.initState();
//     loadUser();
//   }

//   void loadUser() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     setState(() {
//       userName = prefs.getString('userName') ?? 'Admin';
//     });
//   }

//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//   }

//   void logout() async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.clear();
//     Navigator.pushAndRemoveUntil(
//       context,
//       MaterialPageRoute(builder: (_) => LoginPage()),
//       (route) => false,
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final isDesktop = screenWidth > 900;

//     return Scaffold(
//       extendBody: true,
//       body: Container(
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             colors: [
//               Color.fromARGB(255, 4, 74, 67),
//               Color.fromARGB(255, 3, 41, 46),
//               Color.fromARGB(255, 167, 164, 10),
//             ],
//             begin: Alignment.bottomLeft,
//             end: Alignment.topRight,
//           ),
//         ),
//         child: isDesktop ? buildDesktopLayout() : _pages[_selectedIndex],
//       ),

//       // Mobile BottomNavigationBar
//       bottomNavigationBar: isDesktop
//           ? null
//           : ClipRRect(
//               borderRadius: BorderRadius.circular(24),
//               child: BottomNavigationBar(
//                 backgroundColor: Colors.green,
//                 elevation: 0,
//                 currentIndex: _selectedIndex,
//                 onTap: _onItemTapped,
//                 selectedItemColor: Colors.black,
//                 unselectedItemColor: Colors.white70,
//                 type: BottomNavigationBarType.fixed,
//                 items: const [
//                   BottomNavigationBarItem(
//                       icon: Icon(Icons.dashboard), label: 'Dashboard'),
//                   BottomNavigationBarItem(
//                       icon: Icon(Icons.people), label: 'Customers'),
//                   BottomNavigationBarItem(
//                       icon: Icon(Icons.bar_chart), label: 'Report'),
//                   BottomNavigationBarItem(
//                       icon: Icon(Icons.settings), label: 'Settings'),
//                 ],
//               ),
//             ),
//     );
//   }

//   // -------------------- Desktop Layout --------------------
//   Widget buildDesktopLayout() {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;

//     return Center(
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(24),
//         child: BackdropFilter(
//           filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
//           child: Container(
//             width: screenWidth * 0.9,
//             height: screenHeight * 0.9,
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [Color(0x804DB6AC), Color(0x80FF8A65)],
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),
//               borderRadius: BorderRadius.circular(24),
//               border: Border.all(
//                 color: Colors.white.withOpacity(0.2),
//                 width: 1.5,
//               ),
//             ),
//             child: Row(
//               children: [
//                 // ------------------- SIDEBAR -------------------
//                 ClipRRect(
//                   borderRadius: BorderRadius.only(
//                       topRight: Radius.circular(24),
//                       bottomRight: Radius.circular(24)),
//                   child: BackdropFilter(
//                     filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
//                     child: Container(
//                       width: 220,
//                       color: Colors.white.withOpacity(0.05),
//                       child: Column(
//                         children: [
//                           SizedBox(height: 40),
//                           CircleAvatar(
//                             radius: 40,
//                             backgroundColor: Colors.teal.shade800,
//                             child: Text(
//                               userName.isNotEmpty ? userName[0] : 'A',
//                               style:
//                                   TextStyle(color: Colors.white, fontSize: 24),
//                             ),
//                           ),
//                           SizedBox(height: 12),
//                           Text(
//                             userName,
//                             style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 18,
//                                 fontWeight: FontWeight.bold),
//                           ),
//                           SizedBox(height: 30),
//                           // Navigation Items
//                           Expanded(
//                             child: Column(
//                               children: List.generate(_pages.length, (i) {
//                                 IconData icon;
//                                 switch (i) {
//                                   case 0:
//                                     icon = Icons.dashboard;
//                                     break;
//                                   case 1:
//                                     icon = Icons.people;
//                                     break;
//                                   case 2:
//                                     icon = Icons.bar_chart;
//                                     break;
//                                   case 3:
//                                     icon = Icons.settings;
//                                     break;
//                                   default:
//                                     icon = Icons.help;
//                                 }
//                                 return buildNavItem(icon, _titles[i], i);
//                               }),
//                             ),
//                           ),
//                           Divider(color: Colors.white30),
//                           ListTile(
//                             leading: Icon(Icons.logout, color: Colors.redAccent),
//                             title: Text(
//                               'Logout',
//                               style: TextStyle(color: Colors.redAccent),
//                             ),
//                             onTap: logout,
//                           ),
//                           SizedBox(height: 20),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//                 // ------------------- PAGE CONTENT -------------------
//                 Expanded(
//                   child: Padding(
//                     padding: EdgeInsets.all(16),
//                     child: _pages[_selectedIndex],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   // -------------------- Sidebar Navigation Item --------------------
//   Widget buildNavItem(IconData icon, String title, int index) {
//     bool selected = _selectedIndex == index;
//     return GestureDetector(
//       onTap: () => _onItemTapped(index),
//       child: Container(
//         margin: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
//         padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
//         decoration: BoxDecoration(
//           color: selected ? Colors.white.withOpacity(0.1) : Colors.transparent,
//           borderRadius: BorderRadius.circular(12),
//         ),
//         child: Row(
//           children: [
//             Icon(icon, color: Colors.teal.shade200, size: 28),
//             SizedBox(width: 12),
//             Text(
//               title,
//               style: TextStyle(
//                   color: Colors.teal.shade200,
//                   fontWeight: selected ? FontWeight.bold : FontWeight.normal,
//                   fontSize: 14),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // -------------------- Pages --------------------
// class DashboardPage extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Text("Dashboard", style: TextStyle(color: Colors.white, fontSize: 24)),
//     );
//   }
// }

// class CustomerListScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child:
//           Text("Customer List", style: TextStyle(color: Colors.white, fontSize: 24)),
//     );
//   }
// }

// class ReportScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Text("Report", style: TextStyle(color: Colors.white, fontSize: 24)),
//     );
//   }
// }

// class SettingsScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Text("Settings", style: TextStyle(color: Colors.white, fontSize: 24)),
//     );
//   }
// }
