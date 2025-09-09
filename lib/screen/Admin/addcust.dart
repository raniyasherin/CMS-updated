



import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:cms/services/customer_service.dart';

class AddCustomerScreen extends StatefulWidget {
  final Map<String, dynamic>? customer;

  AddCustomerScreen({this.customer});

  @override
  _AddCustomerScreenState createState() => _AddCustomerScreenState();
}

class _AddCustomerScreenState extends State<AddCustomerScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  TextEditingController _nameController = TextEditingController();
  TextEditingController _emailController = TextEditingController();
  TextEditingController _addressController = TextEditingController();
  TextEditingController _placeController = TextEditingController();
  TextEditingController _dobController = TextEditingController();

  bool _loading = false;
  CustomerService _customerService = CustomerService();

  @override
  void initState() {
    super.initState();
    _nameController.text = widget.customer != null ? widget.customer!['name'] ?? '' : '';
    _emailController.text = widget.customer != null ? widget.customer!['email'] ?? '' : '';
    _addressController.text = widget.customer != null ? widget.customer!['address'] ?? '' : '';
    _placeController.text = widget.customer != null ? widget.customer!['place'] ?? '' : '';
    _dobController.text = widget.customer != null ? widget.customer!['dob'] ?? '' : '';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _addressController.dispose();
    _placeController.dispose();
    _dobController.dispose();
    super.dispose();
  }

  Future<void> _selectDOB() async {
    DateTime initialDate = DateTime.tryParse(_dobController.text) ?? DateTime(2000, 1, 1);
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: ColorScheme.light(
            primary: Color(0xFF4DB6AC),
            onPrimary: Colors.white,
            onSurface: Colors.black87,
          ),
          textButtonTheme: TextButtonThemeData(
            style: TextButton.styleFrom(foregroundColor: Color(0xFF4DB6AC)),
          ),
        ),
        child: child!,
      ),
    );

    if (picked != null) {
      _dobController.text = "${picked.year}-${picked.month.toString().padLeft(2,'0')}-${picked.day.toString().padLeft(2,'0')}";
      setState(() {});
    }
  }

  Future<void> _saveCustomer() async {
    if (!_formKey.currentState!.validate()) return;

    Map<String, dynamic> customerData = {
      "name": _nameController.text,
      "email": _emailController.text,
      "address": _addressController.text,
      "place": _placeController.text,
      "dob": _dobController.text,
    };

    setState(() { _loading = true; });

    try {
      if (widget.customer == null) {
        var newCustomer = await _customerService.addCustomer(customerData);
        Navigator.pop(context, newCustomer);
      } else {
        var updatedCustomer = await _customerService.updateCustomer(widget.customer!['id'], customerData);
        Navigator.pop(context, updatedCustomer);
      }
    } catch (e) {
      print("Error saving customer: $e");
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Failed to save customer")));
    } finally {
      setState(() { _loading = false; });
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    bool isDesktop = screenWidth > 800;
    double cardWidth = isDesktop ? 500 : double.infinity;
    double horizontalPadding = isDesktop ? (screenWidth - cardWidth) / 2 : 16.0;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          widget.customer == null ? "Add Customer" : "Update Customer",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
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
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 80),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 100),
                  child: CircleAvatar(
                    radius: 60,
                    backgroundColor: Colors.white.withOpacity(0.25),
                    child: Icon(Icons.person, size: 60, color: Colors.white),
                  ),
                ),
                SizedBox(height: 24),

                // Name
                TextFormField(
                  controller: _nameController,
                  validator: (v) => v!.isEmpty ? "Enter Name" : null,
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white.withOpacity(0.15),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    hintText: "Name",
                    hintStyle: TextStyle(color: Colors.white70),
                  ),
                ),
                SizedBox(height: 16),

                // Email
                TextFormField(
                  controller: _emailController,
                  validator: (v) {
                    if (v == null || v.isEmpty) return "Enter Email";
                    if (!RegExp(r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$").hasMatch(v)) return "Enter a valid Email";
                    return null;
                  },
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white.withOpacity(0.15),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    hintText: "Email",
                    hintStyle: TextStyle(color: Colors.white70),
                  ),
                ),
                SizedBox(height: 16),

                // Address
                TextFormField(
                  controller: _addressController,
                  validator: (v) => v!.isEmpty ? "Enter Address" : null,
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white.withOpacity(0.15),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    hintText: "Address",
                    hintStyle: TextStyle(color: Colors.white70),
                  ),
                ),
                SizedBox(height: 16),

                // Place
                TextFormField(
                  controller: _placeController,
                  validator: (v) => v!.isEmpty ? "Enter Place" : null,
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white.withOpacity(0.15),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    hintText: "Place",
                    hintStyle: TextStyle(color: Colors.white70),
                  ),
                ),
                SizedBox(height: 16),

                // DOB
                TextFormField(
                  controller: _dobController,
                  readOnly: true,
                  onTap: _selectDOB,
                  validator: (v) => v!.isEmpty ? "Select DOB" : null,
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white.withOpacity(0.15),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    hintText: "DOB",
                    hintStyle: TextStyle(color: Colors.white70),
                  ),
                ),
                SizedBox(height: 32),

                // Save/Update button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _loading ? null : _saveCustomer,
                    icon: Icon(Icons.save, color: Colors.black),
                    label: Text(
                      widget.customer == null ? "Add Customer" : "Update Customer",
                      style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                  ),
                ),

                if (_loading) SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
