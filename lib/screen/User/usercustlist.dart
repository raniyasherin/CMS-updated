import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:cms/screen/User/usercustdetails.dart';
import 'package:cms/services/customer_service.dart';

class UserCustomerListScreen extends StatefulWidget {
  @override
  _UserCustomerListScreenState createState() => _UserCustomerListScreenState();
}

class _UserCustomerListScreenState extends State<UserCustomerListScreen> {
  final CustomerService _customerService = CustomerService();
  List<dynamic> customers = [];
  bool isLoading = true;
  String searchQuery = "";
  Timer? _debounce;
  TextEditingController _searchController = TextEditingController();
   // Pagination
  int _currentPage = 0;  // ← This must exist
  final int _rowsPerPage = 10;
  

  @override
  void initState() {
    super.initState();
    _fetchCustomers();
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

Future<void> _fetchCustomers({String keyword = "", int page = 0}) async {
  setState(() => isLoading = true);
  try {
    final data = await _customerService.getCustomers(search: keyword, page: page);
    setState(() {
      customers = data;
      _currentPage = page; // update current page
    });
  } catch (e) {
    print("Error fetching customers: $e");
  } finally {
    setState(() => isLoading = false);
  }
}



  void _onSearchChanged() {
    searchQuery = _searchController.text;
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      _fetchCustomers(keyword: searchQuery);
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isDesktop = screenWidth > 900;
    final horizontalPadding = isDesktop ? 20.0 : 16.0;
    final verticalPadding = isDesktop ? 20.0 : 10.0;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "Customer List",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: Container(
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
        child: SafeArea(
          child: Column(
            children: [
              SizedBox(height: isDesktop ? screenHeight * 0.1 : 10),
              // Search bar
              Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: horizontalPadding, vertical: verticalPadding),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.2),
                      width: 2,
                    ),
                  ),
                  child: TextField(
                    controller: _searchController,
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Search customers...',
                      hintStyle: TextStyle(color: Colors.white70),
                      prefixIcon: Icon(Icons.search, color: Colors.white70),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: isLoading
                    ? Center(child: CircularProgressIndicator(color: Colors.white))
                    : customers.isEmpty
                        ? Center(
                            child: Text(
                              "No customers found",
                              style: TextStyle(color: Colors.white70),
                            ),
                          )
                        : Padding(
                            padding:
                                EdgeInsets.symmetric(horizontal: horizontalPadding),
                            child: isDesktop
                                ? SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Container(
                                      width: screenWidth,
                                      height: 600,
                                      child: DataTable(
                                        columns: const [
                                          DataColumn(
                                              label: Text(
                                            'Name',
                                            style: TextStyle(color: Colors.white),
                                          )),
                                          DataColumn(
                                              label: Text(
                                            'Email',
                                            style: TextStyle(color: Colors.white),
                                          )),
                                          DataColumn(
                                              label: Text(
                                            'Actions',
                                            style: TextStyle(color: Colors.white),
                                          )),
                                        ],
                                        rows: List.generate(customers.length, (index) {
                                          final customer = customers[index];
                                          return DataRow(
                                            color: MaterialStateProperty.all(
                                              Colors.transparent,
                                            ),
                                            cells: [
                                              DataCell(
                                                Text(
                                                  customer['name'] ?? '',
                                                  style: TextStyle(color: Colors.white),
                                                ),
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                      builder: (_) =>
                                                          CustomerDetailsScreen(
                                                              customer: customer),
                                                    ),
                                                  );
                                                },
                                              ),
                                              DataCell(
                                                Text(
                                                  customer['email'] ?? '',
                                                  style: TextStyle(color: Colors.white70),
                                                ),
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                      builder: (_) =>
                                                          CustomerDetailsScreen(
                                                              customer: customer),
                                                    ),
                                                  );
                                                },
                                              ),
                                              DataCell(
                                                Row(
                                                  children: [
                                                    IconButton(
                                                      icon: Icon(Icons.arrow_forward,
                                                          color: Colors.white),
                                                      onPressed: () {
                                                        Navigator.push(
                                                          context,
                                                          MaterialPageRoute(
                                                            builder: (_) =>
                                                                CustomerDetailsScreen(
                                                                    customer:
                                                                        customer),
                                                          ),
                                                        );
                                                      },
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          );
                                        }),
                                      ),
                                    ),
                                  )
                                : ListView.builder(
                                    itemCount: customers.length,
                                    itemBuilder: (context, index) {
                                      final customer = customers[index];
                                      final name = customer['name'] ?? '';
                                      final email = customer['email'] ?? '';

                                      return Padding(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 5),
                                        child: Container(
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(20),
                                            color: Colors.white.withOpacity(0.15),
                                            border: Border.all(
                                              color: Colors.white.withOpacity(0.2),
                                              width: 1.2,
                                            ),
                                          ),
                                          child: ListTile(
                                            contentPadding: EdgeInsets.all(16),
                                            leading: CircleAvatar(
                                              backgroundColor:
                                                  Colors.white.withOpacity(0.25),
                                              child: Icon(Icons.person, color: Colors.white),
                                            ),
                                            title: Text(
                                              name,
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 18,
                                              ),
                                            ),
                                            subtitle: Text(
                                              email,
                                              style: TextStyle(color: Colors.white70),
                                            ),
                                            onTap: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (_) =>
                                                      CustomerDetailsScreen(
                                                          customer: customer),
                                                ),
                                              );
                                            },
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                          ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
