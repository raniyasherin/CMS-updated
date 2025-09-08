import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/auth_service.dart';
import 'login.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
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

    Widget pageContent = SingleChildScrollView(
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
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: Colors.white.withOpacity(0.2),
                  width: 1.5,
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Welcome!",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          userName,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.logout, color: Colors.white, size: 26),
                    onPressed: logoutAndDeleteUser,
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 30),

          // Quick Actions Label
          Text(
            "Quick Actions",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 16),

          // Quick Action Cards
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              for (var card in [
                {
                  'count': '12000',
                  'title': 'Customers',
                  'icon': Icons.people,
                  'color': Color(0xFFE0F2F1),
                  'textColor': Colors.black,
                },
                {
                  'icon': Icons.check_circle,
                  'title': 'Active',
                  'count': '85',
                  'color': Color(0xFFE0F2F1),
                  'textColor': Colors.black,
                },
                {
                  'icon': Icons.cancel,
                  'title': 'Inactive',
                  'count': '35',
                  'color': Color(0xFFFFECE6),
                  'textColor': Colors.black,
                },
              ])
                Container(
                  width:
                      isDesktop
                          ? (screenWidth * 0.85 / 4) - 20
                          : (screenWidth - 48) / 3.2,
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 20, horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.25),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.2),
                        width: 1.5,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          card['count'] as String,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: card['textColor'] as Color,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          card['title'] as String,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: (card['textColor'] as Color).withOpacity(
                              0.8,
                            ),
                          ),
                        ),
                        SizedBox(height: 8),
                        Icon(
                          card['icon'] as IconData,
                          size: 28,
                          color: card['textColor'] as Color,
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),

          SizedBox(height: 40),
          // Customer Distribution Label
          Text(
            "Customer Distribution",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 20),

          // Bar Chart
          Container(
            height: isDesktop ? 310 : 300,
            width: double.infinity,
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: Colors.white.withOpacity(0.2),
                width: 1.5,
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
                              "Riyadh",
                              style: TextStyle(color: Colors.white),
                            );
                          case 1:
                            return Text(
                              "Jeddah",
                              style: TextStyle(color: Colors.white),
                            );
                          case 2:
                            return Text(
                              "Dammam",
                              style: TextStyle(color: Colors.white),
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
                    barRods: [BarChartRodData(toY: 40, color: Colors.white)],
                  ),
                  BarChartGroupData(
                    x: 1,
                    barRods: [
                      BarChartRodData(toY: 25, color: Color(0xFFFF8A65)),
                    ],
                  ),
                  BarChartGroupData(
                    x: 2,
                    barRods: [
                      BarChartRodData(
                        toY: 15,
                        color: Color.fromARGB(255, 225, 227, 227),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );

    // Responsive Scaffold Body
    return Scaffold(
      body: Container(
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF4DB6AC), Color(0xFFFF8A65)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child:
            isDesktop
                ? Center(
                  child: Container(
                    width: screenWidth * 0.88,
                    padding: EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(32),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.3),
                        width: 1.5,
                      ),
                    ),
                    child: pageContent,
                  ),
                )
                : pageContent,
      ),
    );
  }
}
