import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:cms/screen/addcust.dart' show AddCustomerScreen;
import 'package:cms/screen/CustPro.dart';
import 'package:cms/services/customer_service.dart';
import 'package:cms/CustEdit.dart';

class CustomerListScreen extends StatefulWidget {
  @override
  _CustomerListScreenState createState() => _CustomerListScreenState();
}

class _CustomerListScreenState extends State<CustomerListScreen> {
  final CustomerService _customerService = CustomerService();
  List<dynamic> customers = [];
  bool isLoading = true;
  String searchQuery = "";
  Timer? _debounce;
  TextEditingController _searchController = TextEditingController();

  // Pagination
  int _currentPage = 0; // ← This must exist
  final int _rowsPerPage = 10;

  // Get items for the current page
  List<dynamic> get _currentPageItems {
    final startIndex = _currentPage * _rowsPerPage;
    final endIndex = startIndex + _rowsPerPage;
    return customers.sublist(
      startIndex,
      endIndex > customers.length ? customers.length : endIndex,
    );
  }

  int get _totalPages => (customers.length / _rowsPerPage).ceil();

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
      final data = await _customerService.getCustomers(
        search: keyword,
        page: page,
      );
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

  void _addCustomer() async {
    final newCustomer = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => AddCustomerScreen()),
    );
    if (newCustomer != null) {
      _fetchCustomers(keyword: searchQuery);
    }
  }

  void _editCustomer(int index) async {
    final updatedCustomer = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => EditCustomerScreen(customer: customers[index]),
      ),
    );
    if (updatedCustomer != null) {
      await _customerService.updateCustomer(
        customers[index]['id'],
        updatedCustomer,
      );
      _fetchCustomers(keyword: searchQuery);
    }
  }

  void _deleteCustomer(int index) async {
    final confirm = await showDialog(
      context: context,
      builder:
          (_) => AlertDialog(
            title: Text("Confirm Delete"),
            content: Text("Are you sure you want to delete this customer?"),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: Text("Cancel"),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, true),
                child: Text("Delete", style: TextStyle(color: Colors.red)),
              ),
            ],
          ),
    );

    if (confirm == true) {
      await _customerService.deleteCustomer(customers[index]['id']);
      _fetchCustomers(keyword: searchQuery);
    }
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;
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
            colors: [Color(0xFF4DB6AC), Color(0xFFFF8A65)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              SizedBox(height: isDesktop ? screenHeight * 0.1 : 10),

              // Search bar
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: horizontalPadding,
                  vertical: verticalPadding,
                ),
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

              // Customer List
              Expanded(
                child:
                    isLoading
                        ? Center(
                          child: CircularProgressIndicator(color: Colors.white),
                        )
                        : customers.isEmpty
                        ? Center(
                          child: Text(
                            "No customers found",
                            style: TextStyle(color: Colors.white70),
                          ),
                        )
                        : Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: horizontalPadding,
                          ),
                          child: Column(
                            children: [
                              Expanded(
                                child:
                                    isDesktop
                                        ? SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          child: Container(
                                            width: screenWidth,
                                            child: DataTable(
                                              columns: const [
                                                DataColumn(
                                                  label: Text(
                                                    'Name',
                                                    style: TextStyle(
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                ),
                                                DataColumn(
                                                  label: Text(
                                                    'Email',
                                                    style: TextStyle(
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                ),
                                                DataColumn(
                                                  label: Text(
                                                    'Actions',
                                                    style: TextStyle(
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                              rows: List.generate(_currentPageItems.length, (
                                                index,
                                              ) {
                                                final customer =
                                                    _currentPageItems[index];
                                                return DataRow(
                                                  color:
                                                      MaterialStateProperty.all(
                                                        Colors.transparent,
                                                      ),
                                                  cells: [
                                                    DataCell(
                                                      Text(
                                                        customer['name'] ?? '',
                                                        style: TextStyle(
                                                          color: Colors.white,
                                                        ),
                                                      ),
                                                      onTap: () {
                                                        Navigator.push(
                                                          context,
                                                          MaterialPageRoute(
                                                            builder:
                                                                (
                                                                  _,
                                                                ) => CustomerDetailScreen(
                                                                  customer:
                                                                      customer,
                                                                ),
                                                          ),
                                                        );
                                                      },
                                                    ),
                                                    DataCell(
                                                      Text(
                                                        customer['email'] ?? '',
                                                        style: TextStyle(
                                                          color: Colors.white70,
                                                        ),
                                                      ),
                                                      onTap: () {
                                                        Navigator.push(
                                                          context,
                                                          MaterialPageRoute(
                                                            builder:
                                                                (
                                                                  _,
                                                                ) => CustomerDetailScreen(
                                                                  customer:
                                                                      customer,
                                                                ),
                                                          ),
                                                        );
                                                      },
                                                    ),
                                                    DataCell(
                                                      Row(
                                                        children: [
                                                          IconButton(
                                                            icon: Icon(
                                                              Icons.edit,
                                                              color:
                                                                  Colors.white,
                                                            ),
                                                            onPressed:
                                                                () => _editCustomer(
                                                                  index +
                                                                      _currentPage *
                                                                          _rowsPerPage,
                                                                ),
                                                          ),
                                                          IconButton(
                                                            icon: Icon(
                                                              Icons.delete,
                                                              color:
                                                                  Colors
                                                                      .redAccent,
                                                            ),
                                                            onPressed:
                                                                () => _deleteCustomer(
                                                                  index +
                                                                      _currentPage *
                                                                          _rowsPerPage,
                                                                ),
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
                                          itemCount: _currentPageItems.length,
                                          itemBuilder: (context, index) {
                                            final customer =
                                                _currentPageItems[index];
                                            final globalIndex =
                                                index +
                                                _currentPage * _rowsPerPage;
                                            final name = customer['name'] ?? '';
                                            final email =
                                                customer['email'] ?? '';

                                            return Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    vertical: 5,
                                                  ),
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(20),
                                                  color: Colors.white
                                                      .withOpacity(0.15),
                                                  border: Border.all(
                                                    color: Colors.white
                                                        .withOpacity(0.2),
                                                    width: 1.2,
                                                  ),
                                                ),
                                                child: ListTile(
                                                  contentPadding:
                                                      EdgeInsets.all(16),
                                                  leading: CircleAvatar(
                                                    backgroundColor: Colors
                                                        .white
                                                        .withOpacity(0.25),
                                                    child: Icon(
                                                      Icons.person,
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                  title: Text(
                                                    name,
                                                    style: TextStyle(
                                                      color: Colors.white,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize: 18,
                                                    ),
                                                  ),
                                                  subtitle: Text(
                                                    email,
                                                    style: TextStyle(
                                                      color: Colors.white70,
                                                    ),
                                                  ),
                                                  onTap: () {
                                                    Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                        builder:
                                                            (_) =>
                                                                CustomerDetailScreen(
                                                                  customer:
                                                                      customer,
                                                                ),
                                                      ),
                                                    );
                                                  },
                                                  trailing: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      IconButton(
                                                        icon: Icon(
                                                          Icons.edit,
                                                          color: Colors.white,
                                                        ),
                                                        onPressed:
                                                            () => _editCustomer(
                                                              globalIndex,
                                                            ),
                                                      ),
                                                      IconButton(
                                                        icon: Icon(
                                                          Icons.delete,
                                                          color:
                                                              Colors.redAccent,
                                                        ),
                                                        onPressed:
                                                            () =>
                                                                _deleteCustomer(
                                                                  globalIndex,
                                                                ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                              ),

                              // Pagination Controls
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  IconButton(
                                    icon: Icon(
                                      Icons.arrow_back_ios,
                                      color: Colors.white,
                                    ),
                                    onPressed:
                                        _currentPage > 0
                                            ? () =>
                                                setState(() => _currentPage--)
                                            : null,
                                  ),
                                  Text(
                                    "Page ${_currentPage + 1} of $_totalPages",
                                    style: TextStyle(color: Colors.white),
                                  ),
                                  IconButton(
                                    icon: Icon(
                                      Icons.arrow_forward_ios,
                                      color: Colors.white,
                                    ),
                                    onPressed:
                                        _currentPage < _totalPages - 1
                                            ? () =>
                                                setState(() => _currentPage++)
                                            : null,
                                  ),
                                ],
                              ),
                              SizedBox(height: 10),
                            ],
                          ),
                        ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 100, right: 20),
        child: FloatingActionButton(
          onPressed: _addCustomer,
          backgroundColor: Colors.white.withOpacity(0.25),
          child: Icon(Icons.add, color: Colors.white),
          elevation: 0,
        ),
      ),
    );
  }
}
