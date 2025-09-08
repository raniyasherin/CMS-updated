import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../services/auth_service.dart';
import 'login.dart';

class UserHomePage extends StatefulWidget {
  final String userName;
  final int userId;
  final String userRole;
  final VoidCallback toggleTheme;
  final bool isDarkMode;

  const UserHomePage({
    Key? key,
    required this.userName,
    required this.userId,
    required this.userRole,
     required this.toggleTheme,
    required this.isDarkMode,
  }) : super(key: key);

  @override
  _UserHomePageState createState() => _UserHomePageState();
}

class _UserHomePageState extends State<UserHomePage> {
  late String userName;
  late int userId;
  late String userRole;
  AuthService authService = AuthService();

  @override
  void initState() {
    super.initState();
    userName = widget.userName;
    userId = widget.userId;
    userRole = widget.userRole;
  }

  Future<void> logoutAndDeleteUser() async {
    try {
      await authService.deleteUser();
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => LoginPage()),
        (route) => false,
      );
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error during logout')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth > 900;

    // Content of the page
    Widget pageContent = SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 40 : 16,
        vertical: 20,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top bar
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
            "Customer Stats",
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
              _buildCard("12000", "Customers", Icons.people, screenWidth, isDesktop),
              _buildCard("85", "Active", Icons.check_circle, screenWidth, isDesktop),
              _buildCard("35", "Inactive", Icons.cancel, screenWidth, isDesktop),
            ],
          ),

          SizedBox(height: 40),
          // Customer Distribution
          Text(
            "Customer Distribution",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 20),

          // Bar chart container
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
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        switch (value.toInt()) {
                          case 0:
                            return Text("Riyadh", style: TextStyle(color: Colors.white));
                          case 1:
                            return Text("Jeddah", style: TextStyle(color: Colors.white));
                          case 2:
                            return Text("Dammam", style: TextStyle(color: Colors.white));
                          default:
                            return Text("");
                        }
                      },
                    ),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: true),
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
                    barRods: [BarChartRodData(toY: 25, color: Colors.orange)],
                  ),
                  BarChartGroupData(
                    x: 2,
                    barRods: [BarChartRodData(toY: 15, color: Colors.grey)],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );

    // Responsive scaffold body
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
        child: isDesktop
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

  Widget _buildCard(
      String count, String title, IconData icon, double screenWidth, bool isDesktop) {
    double width = isDesktop ? (screenWidth * 0.85 / 4) - 20 : (screenWidth - 48) / 3.2;

    return Container(
      width: width,
      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.25),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.2), width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(count, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
          SizedBox(height: 4),
          Text(title, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Colors.black87)),
          SizedBox(height: 8),
          Icon(icon, color: Colors.black, size: 28),
        ],
      ),
    );
  }
}
