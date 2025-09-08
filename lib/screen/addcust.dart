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
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _addressController;
  late TextEditingController _placeController;
  late TextEditingController _dobController;
  bool _loading = false;
  final CustomerService _customerService = CustomerService();

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(
      text: widget.customer?['name'] ?? '',
    );
    _emailController = TextEditingController(
      text: widget.customer?['email'] ?? '',
    );
    _addressController = TextEditingController(
      text: widget.customer?['address'] ?? '',
    );
    _placeController = TextEditingController(
      text: widget.customer?['place'] ?? '',
    );
    _dobController = TextEditingController(text: widget.customer?['dob'] ?? '');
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
    DateTime initialDate =
        DateTime.tryParse(_dobController.text) ?? DateTime(2000, 1, 1);
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder:
          (context, child) => Theme(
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
      setState(() {
        _dobController.text =
            "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
      });
    }
  }

  Future<void> _saveCustomer() async {
    if (!_formKey.currentState!.validate()) return;

    final customerData = {
      "name": _nameController.text,
      "email": _emailController.text,
      "address": _addressController.text,
      "place": _placeController.text,
      "dob": _dobController.text,
    };

    setState(() => _loading = true);

    try {
      if (widget.customer == null) {
        final newCustomer = await _customerService.addCustomer(customerData);
        Navigator.pop(context, newCustomer);
      } else {
        final updatedCustomer = await _customerService.updateCustomer(
          widget.customer!['id'],
          customerData,
        );
        Navigator.pop(context, updatedCustomer);
      }
    } catch (e) {
      print('Error saving customer: $e');
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Failed to save customer')));
    } finally {
      setState(() => _loading = false);
    }
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller, {
    bool readOnly = false,
    VoidCallback? onTap,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        SizedBox(height: 6),
        TextFormField(
          controller: controller,
          readOnly: readOnly,
          onTap: onTap,
          validator: validator,
          style: TextStyle(color: Colors.white),
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white.withOpacity(0.15),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide.none,
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            hintStyle: TextStyle(color: Colors.white70),
          ),
        ),
        SizedBox(height: 16),
      ],
    );
  }

  Widget _buildForm() {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          CircleAvatar(
            radius: 60,
            backgroundColor: Colors.white.withOpacity(0.25),
            child: Icon(Icons.person, size: 60, color: Colors.white),
          ),
          SizedBox(height: 24),
          _buildTextField(
            "Name",
            _nameController,
            validator: (v) => v!.isEmpty ? "Enter Name" : null,
          ),
          _buildTextField(
            "Email",
            _emailController,
            validator: (v) {
              if (v == null || v.isEmpty) return "Enter Email";
              // Regex for proper email format
              final emailRegex = RegExp(
                r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
              );
              if (!emailRegex.hasMatch(v)) return "Enter a valid Email";
              return null;
            },
          ),

          _buildTextField(
            "Address",
            _addressController,
            validator: (v) => v!.isEmpty ? "Enter Address" : null,
          ),
          _buildTextField(
            "Place",
            _placeController,
            validator: (v) => v!.isEmpty ? "Enter Place" : null,
          ),
          _buildTextField(
            "DOB",
            _dobController,
            readOnly: true,
            onTap: _selectDOB,
            validator: (v) => v!.isEmpty ? "Select DOB" : null,
          ),
          SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _loading ? null : _saveCustomer,
              icon: Icon(Icons.save, color: Colors.black),
              label: Text(
                widget.customer == null ? "Add Customer" : "Update Customer",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                padding: EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ),
          if (_loading) SizedBox(height: 16),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth > 800;
    final cardWidth = isDesktop ? 500.0 : double.infinity;
    final horizontalPadding = isDesktop ? (screenWidth - cardWidth) / 2 : 16.0;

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
            colors: [Color(0xFF4DB6AC), Color(0xFFFF8A65)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: 80,
            ),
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
                          child: _buildForm(),
                        ),
                      ),
                    )
                    : Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: _buildForm(),
                    ),
          ),
        ),
      ),
    );
  }
}
