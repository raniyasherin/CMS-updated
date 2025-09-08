import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:cms/services/customer_service.dart';

class CustomerDetailScreen extends StatefulWidget {
  final Map<String, dynamic> customer;
  final Function(Map<String, dynamic>)? onCustomerUpdated;
  final Function(int)? onCustomerDeleted;

  CustomerDetailScreen({
    required this.customer,
    this.onCustomerUpdated,
    this.onCustomerDeleted,
  });

  @override
  _CustomerDetailScreenState createState() => _CustomerDetailScreenState();
}

class _CustomerDetailScreenState extends State<CustomerDetailScreen> {
  final CustomerService _customerService = CustomerService();
  List<dynamic> customers = [];
  bool isLoading = true;
  String searchQuery = "";
  Timer? _debounce;
  TextEditingController _searchController = TextEditingController();
  // Pagination
  int _currentPage = 0; // ← This must exist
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

  Widget _buildField(
    String label,
    String value, {
    Color textColor = Colors.white,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(fontWeight: FontWeight.bold, color: textColor),
        ),
        SizedBox(height: 6),
        TextFormField(
          initialValue: value,
          readOnly: true,
          style: TextStyle(color: textColor),
          decoration: InputDecoration(
            filled: true,
            fillColor:
                textColor == Colors.white
                    ? Colors.white.withOpacity(0.15)
                    : Colors.white.withOpacity(0.25),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide.none,
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            hintStyle: TextStyle(color: Colors.grey),
          ),
        ),
        SizedBox(height: 16),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isDesktop = screenWidth > 800;
    final double cardWidth = isDesktop ? 600 : double.infinity;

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
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF4DB6AC), Color(0xFFFF8A65)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(20),
            child:
                isDesktop
                    ? ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                        child: Container(
                          width: cardWidth,
                          padding: EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.2),
                              width: 1.5,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Center(
                                child: CircleAvatar(
                                  radius: 60,
                                  backgroundColor: Colors.white.withOpacity(
                                    0.25,
                                  ),
                                  child: Icon(
                                    Icons.person,
                                    size: 60,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              SizedBox(height: 24),
                              _buildField(
                                "Name",
                                widget.customer['name'] ?? '',
                                textColor: Colors.white,
                              ),
                              _buildField(
                                "Email",
                                widget.customer['email'] ?? '',
                                textColor: Colors.white,
                              ),
                              _buildField(
                                "Address",
                                widget.customer['address'] ?? '',
                                textColor: Colors.white,
                              ),
                              _buildField(
                                "Place",
                                widget.customer['place'] ?? '',
                                textColor: Colors.white,
                              ),
                              _buildField(
                                "DOB",
                                widget.customer['dob'] ?? '',
                                textColor: Colors.white,
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                    : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: CircleAvatar(
                            radius: 60,
                            backgroundColor: Colors.white.withOpacity(0.25),
                            child: Icon(
                              Icons.person,
                              size: 60,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        SizedBox(height: 20),
                        _buildField("Name", widget.customer['name'] ?? ''),
                        _buildField("Email", widget.customer['email'] ?? ''),
                        _buildField(
                          "Address",
                          widget.customer['address'] ?? '',
                        ),
                        _buildField("Place", widget.customer['place'] ?? ''),
                        _buildField("DOB", widget.customer['dob'] ?? ''),
                      ],
                    ),
          ),
        ),
      ),
    );
  }
}
