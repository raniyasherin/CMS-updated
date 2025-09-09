// import 'dart:ui';
// import 'package:flutter/material.dart';
// import 'package:fl_chart/fl_chart.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import '../services/auth_service.dart';
// import 'LoginPage.dart';

// class UserHomePage extends StatefulWidget {
//   final String userName;
//   final int userId;
//   final String userRole;
 

//   const UserHomePage({
//     Key? key,
//     required this.userName,
//     required this.userId,
//     required this.userRole,
    
//   }) : super(key: key);

//   @override
//   _UserHomePageState createState() => _UserHomePageState();
// }

// class _UserHomePageState extends State<UserHomePage> {
//   late String userName;
//   late int userId;
//   late String userRole;
//   AuthService authService = AuthService();

//   @override
//   void initState() {
//     super.initState();
//     userName = widget.userName;
//     userId = widget.userId;
//     userRole = widget.userRole;
//   }

//   void loadUser() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     setState(() {
//       userName = prefs.getString('userName') ?? 'User Name';
//     });
//   }


//   Future<void> logoutAndDeleteUser() async {
//     try {
//       await authService.deleteUser();
//       Navigator.pushAndRemoveUntil(
//         context,
//         MaterialPageRoute(builder: (_) => LoginPage()),
//         (route) => false,
//       );
//     } catch (e) {
//       ScaffoldMessenger.of(context)
//           .showSnackBar(SnackBar(content: Text('Error during logout')));
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final isDesktop = screenWidth > 900;

//     // Content of the page
//     Widget pageContent = SingleChildScrollView(
//       padding: EdgeInsets.symmetric(
//         horizontal: isDesktop ? 40 : 16,
//         vertical: 20,
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Top bar
//           Padding(
//             padding: const EdgeInsets.only(top: 40),
//             child: Container(
//               padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//               decoration: BoxDecoration(
//                 color: Colors.transparent,
//                 borderRadius: BorderRadius.circular(24),
//                 border: Border.all(
//                   color: Colors.white.withOpacity(0.2),
//                   width: 1.5,
//                 ),
//               ),
//               child: Row(
//                 children: [
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           "Welcome!",
//                           style: TextStyle(
//                             fontSize: 20,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.white,
//                           ),
//                         ),
//                         Text(
//                           userName,
//                           style: TextStyle(
//                             fontSize: 14,
//                             fontWeight: FontWeight.w500,
//                             color: Colors.white70,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   IconButton(
//                     icon: Icon(Icons.logout, color: Colors.white, size: 26),
//                     onPressed: logoutAndDeleteUser,
//                   ),
                 
//                 ],
//               ),
//             ),
//           ),
//           SizedBox(height: 30),

//           // Quick Actions Label
//           Text(
//             "Customer Stats",
//             style: TextStyle(
//               fontSize: 24,
//               fontWeight: FontWeight.w600,
//               color: Colors.white,
//             ),
//           ),
//           SizedBox(height: 16),

//           // Quick Action Cards
//           Wrap(
//             spacing: 16,
//             runSpacing: 16,
//             children: [
//               _buildCard("12000", "Customers", Icons.people, screenWidth, isDesktop),
//               _buildCard("85", "Active", Icons.check_circle, screenWidth, isDesktop),
//               _buildCard("35", "Inactive", Icons.cancel, screenWidth, isDesktop),
//             ],
//           ),

//           SizedBox(height: 40),
//           // Customer Distribution
//           Text(
//             "Customer Distribution",
//             style: TextStyle(
//               fontSize: 24,
//               fontWeight: FontWeight.w600,
//               color: Colors.white,
//             ),
//           ),
//           SizedBox(height: 20),

//           // Bar chart container
//           Container(
//             height: isDesktop ? 310 : 300,
//             width: double.infinity,
//             padding: EdgeInsets.all(20),
//             decoration: BoxDecoration(
//               color: Colors.white.withOpacity(0.15),
//               borderRadius: BorderRadius.circular(24),
//               border: Border.all(
//                 color: Colors.white.withOpacity(0.2),
//                 width: 1.5,
//               ),
//             ),
//             child: BarChart(
//               BarChartData(
//                 alignment: BarChartAlignment.spaceAround,
//                 barTouchData: BarTouchData(enabled: true),
//                 titlesData: FlTitlesData(
//                   bottomTitles: AxisTitles(
//                     sideTitles: SideTitles(
//                       showTitles: true,
//                       getTitlesWidget: (value, meta) {
//                         switch (value.toInt()) {
//                           case 0:
//                             return Text("Riyadh", style: TextStyle(color: Colors.white));
//                           case 1:
//                             return Text("Jeddah", style: TextStyle(color: Colors.white));
//                           case 2:
//                             return Text("Dammam", style: TextStyle(color: Colors.white));
//                           default:
//                             return Text("");
//                         }
//                       },
//                     ),
//                   ),
//                   leftTitles: AxisTitles(
//                     sideTitles: SideTitles(showTitles: true),
//                   ),
//                 ),
//                 borderData: FlBorderData(show: false),
//                 barGroups: [
//                   BarChartGroupData(
//                     x: 0,
//                     barRods: [BarChartRodData(toY: 40, color: Colors.white)],
//                   ),
//                   BarChartGroupData(
//                     x: 1,
//                     barRods: [BarChartRodData(toY: 25, color: Colors.orange)],
//                   ),
//                   BarChartGroupData(
//                     x: 2,
//                     barRods: [BarChartRodData(toY: 15, color: Colors.grey)],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );

//     // Responsive scaffold body
//     return Scaffold(
//       body: Container(
//         height: double.infinity,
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
//         child: isDesktop
//             ? Center(
//                 child: pageContent,
//               )
//             : pageContent,
//       ),
//     );
//   }

//   Widget _buildCard(
//       String count, String title, IconData icon, double screenWidth, bool isDesktop) {
//     double width = isDesktop ? (screenWidth * 0.85 / 4) - 20 : (screenWidth - 48) / 3.2;

//     return Container(
//       width: width,
//       padding: EdgeInsets.symmetric(vertical: 20, horizontal: 12),
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(0.25),
//         borderRadius: BorderRadius.circular(24),
//         border: Border.all(color: Colors.white.withOpacity(0.2), width: 1.5),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(count, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
//           SizedBox(height: 4),
//           Text(title, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Colors.black87)),
//           SizedBox(height: 8),
//           Icon(icon, color: Colors.black, size: 28),
//         ],
//       ),
//     );
//   }
// }






// -------------------- User Home Page --------------------
import 'dart:ui';

import 'package:cms/screen/LoginPage.dart';
import 'package:cms/services/auth_service.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserHomePage extends StatefulWidget {
  @override
  _UserHomePageState createState() => _UserHomePageState();
}

class _UserHomePageState extends State<UserHomePage> {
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

    return Container(
      width: double.infinity,
      height: double.infinity,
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

      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: isDesktop ? 40 : 16,
          vertical: 20,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Bar
            Padding(
              padding: const EdgeInsets.only(top: 40),
              child: Padding(
                padding: const EdgeInsets.only(top: 10,left: 20,bottom: 10),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "WELCOME !!",
                                style: TextStyle(
                                  fontSize: 25,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
              
                              if (!isDesktop)
                                IconButton(
                                  icon: Icon(
                                    Icons.logout,
                                    color: Colors.white70,
                                    size: 26,
                                  ),
                                  onPressed: logoutAndDeleteUser,
                                ),
                            ],
                          ),
                          Text(
                            userName,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Colors.white,
                            ),
                          ),
                         
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 50),
            // Quick Stats
            Text(
              "Your Stats",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 16),
            isDesktop
                ? Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  children: [
                    buildStatCard(
                      "1200",
                      "Active Customers",
                      Icons.person_3,
                      isDesktop,
                    ),
                    buildStatCard(
                      "500",
                      "Inactive Customers",
                      Icons.check_circle,
                      isDesktop,
                    ),
                    buildStatCard(
                      "200",
                      "Pending Customers",
                      Icons.pending_actions,
                      isDesktop,
                    ),
                  ],
                )
                : Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      child: buildStatCard(
                        "1200",
                        "Active Customers",
                        Icons.person_3,
                        isDesktop,
                      ),
                    ),
                    Expanded(
                      child: buildStatCard(
                        "500",
                        "Inactive Customers",
                        Icons.check_circle,
                        isDesktop,
                      ),
                    ),
                    Expanded(
                      child: buildStatCard(
                        "200",
                        "Pending Customers",
                        Icons.pending_actions,
                        isDesktop,
                      ),
                    ),
                  ],
                ),

            SizedBox(height: 40),
            // Activity Chart
            Text(
              "Your Activity",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 20),
            Container(
              height: isDesktop ? 320 : 250, // height for desktop/mobile
              // padding: EdgeInsets.all(20),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // -------- Pie Chart Card --------
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(
                          sigmaX: 10,
                          sigmaY: 10,
                        ), // blur effect
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(
                              0.2,
                            ), // semi-transparent white
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.3),
                            ),
                          ),
                          child: PieChart(
                            PieChartData(
                              sectionsSpace: 2,
                              centerSpaceRadius: 40,
                              borderData: FlBorderData(show: false),
                              sections: [
                                PieChartSectionData(
                                  value: 40,
                                  color: Colors.teal,
                                  radius: 50,
                                  title: '40%',
                                  titleStyle: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                                PieChartSectionData(
                                  value: 30,
                                  color: Colors.orange,
                                  radius: 50,
                                  title: '30%',
                                  titleStyle: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                                PieChartSectionData(
                                  value: 30,
                                  color: Colors.grey,
                                  radius: 50,
                                  title: '30%',
                                  titleStyle: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(width: 30), // separation between cards
                  // -------- Bar Chart Card --------
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(
                          sigmaX: 10,
                          sigmaY: 10,
                        ), // frosted effect
                        child: Container(
                          //  padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(
                              0.2,
                            ), // semi-transparent white
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.3),
                            ),
                          ),
                          child: BarChart(
                            BarChartData(
                              alignment: BarChartAlignment.spaceAround,
                              barTouchData: BarTouchData(enabled: true),
                              titlesData: FlTitlesData(
                                leftTitles: AxisTitles(
                                  sideTitles: SideTitles(showTitles: true),
                                ),
                                bottomTitles: AxisTitles(
                                  sideTitles: SideTitles(
                                    showTitles: true,
                                    getTitlesWidget: (value, meta) {
                                      switch (value.toInt()) {
                                        case 0:
                                          return Text(
                                            "Jan",
                                            style: TextStyle(
                                              color: Colors.black,
                                            ),
                                          );
                                        case 1:
                                          return Text(
                                            "Feb",
                                            style: TextStyle(
                                              color: Colors.black,
                                            ),
                                          );
                                        case 2:
                                          return Text(
                                            "Mar",
                                            style: TextStyle(
                                              color: Colors.black,
                                            ),
                                          );
                                        default:
                                          return Text("");
                                      }
                                    },
                                  ),
                                ),
                              ),
                              borderData: FlBorderData(show: false),
                              barGroups: [
                                BarChartGroupData(
                                  x: 0,
                                  barRods: [
                                    BarChartRodData(
                                      toY: 8,
                                      color: Colors.teal,
                                      width: 30,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                  ],
                                ),
                                BarChartGroupData(
                                  x: 1,
                                  barRods: [
                                    BarChartRodData(
                                      toY: 5,
                                      color: Colors.orange,
                                      width: 30,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                  ],
                                ),
                                BarChartGroupData(
                                  x: 2,
                                  barRods: [
                                    BarChartRodData(
                                      toY: 3,
                                      color: Colors.grey,
                                      width: 20,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildStatCard(
    String count,
    String title,
    IconData icon,
    bool isDesktop,
  ) {
    return Container(
      width: isDesktop ? 280 : null, // wider on desktop, flexible on mobile
      margin: EdgeInsets.symmetric(horizontal: isDesktop ? 12 : 4, vertical: 8),
      padding: EdgeInsets.symmetric(
        vertical: isDesktop ? 30 : 16,
        horizontal: isDesktop ? 30 : 12,
      ),
      decoration: BoxDecoration(
        color: Colors.white30,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white24),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            count,
            style: TextStyle(
              fontSize: isDesktop ? 22 : 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              fontSize: isDesktop ? 14 : 12,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 8),
          Icon(icon, size: isDesktop ? 32 : 22, color: Colors.white),
        ],
      ),
    );
  }
}


