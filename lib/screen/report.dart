import 'package:flutter/material.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       body: Container(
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
       )

    );
  }
}