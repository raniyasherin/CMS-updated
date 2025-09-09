import 'dart:ui';
import 'package:flutter/material.dart';

class CustomerDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> customer;

  CustomerDetailsScreen({required this.customer});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth > 900;

    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text('Customer Details'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Container(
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
     child: isDesktop
    ? Row(
        crossAxisAlignment: CrossAxisAlignment.start, // align at top
        children: [
         
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20), // remove huge top padding
              child: Padding(
                padding: const EdgeInsets.only(top: 80),
                child: DataTable(
                  columnSpacing: 20,
                  headingRowColor: WidgetStateProperty.all(Colors.transparent),
                  dataRowColor: WidgetStateProperty.all(Colors.transparent),
                  columns: const [
                    DataColumn(
                        label: Text(
                      'Field',
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    )),
                    DataColumn(
                        label: Text(
                      'Value',
                      style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold),
                    )),
                  ],
                  rows: [
                    _dataRow("Name", customer['name'] ?? "N/A"),
                    _dataRow("Email", customer['email'] ?? "N/A"),
                    _dataRow("Phone", customer['phone'] ?? "N/A"),
                    _dataRow("Address", customer['address'] ?? "N/A"),
                    _dataRow("Place", customer['place'] ?? "N/A"),
                    _dataRow("DOB", customer['dob'] ?? "N/A"),
                  ],
                ),
              ),
            ),
          ),
        ],
      )

            : SingleChildScrollView(
                padding: EdgeInsets.all(16),
                child: _mobileLayout(),
              ),
      ),
    );
  }

  // Mobile card layout (unchanged)
  Widget _mobileLayout() {
    return Padding(
      padding: const EdgeInsets.only(top: 200),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
          child: Container(
            padding: EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Colors.white.withOpacity(0.2), width: 1.5),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: CircleAvatar(
                    radius: 60,
                    backgroundColor: Colors.white.withOpacity(0.25),
                    child: Icon(Icons.person, size: 60, color: Colors.white),
                  ),
                ),
                SizedBox(height: 24),
                _detailRow("Name", customer['name'] ?? "N/A"),
                _detailRow("Email", customer['email'] ?? "N/A"),
                _detailRow("Address", customer['address'] ?? "N/A"),
                _detailRow("Place", customer['place'] ?? "N/A"),
                _detailRow("DOB", customer['dob'] ?? "N/A"),
              ],
            ),
          ),
        ),
      ),
    );
  }

  DataRow _dataRow(String field, String value) {
    return DataRow(cells: [
      DataCell(Text(field, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
      DataCell(Text(value, style: TextStyle(color: Colors.white70))),
    ]);
  }

  Widget _detailRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 90,
            child: Text(
              "$title:",
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 16),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}
