import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:cms/services/customer_service.dart';
import 'package:responsive_builder/responsive_builder.dart';

class EditCustomerScreen extends StatefulWidget {
  final Map<String, dynamic> customer;

  EditCustomerScreen({required this.customer});

  @override
  _EditCustomerScreenState createState() => _EditCustomerScreenState();
}

class _EditCustomerScreenState extends State<EditCustomerScreen> {
  final _formKey = GlobalKey<FormState>();
  final CustomerService _customerService = CustomerService();

  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _addressController;
  late TextEditingController _placeController;
  late TextEditingController _dobController;

  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.customer['name']);
    _emailController = TextEditingController(text: widget.customer['email']);
    _addressController = TextEditingController(text: widget.customer['address']);
    _placeController = TextEditingController(text: widget.customer['place']);
    _dobController = TextEditingController(text: widget.customer['dob']);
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
      final result = await _customerService.updateCustomer(
        widget.customer['id'],
        customerData,
      );
      Navigator.pop(context, result);
    } catch (e) {
      print('Error saving customer: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to save customer')),
      );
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

  Widget _buildForm(double width) {
    return Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 50,
            backgroundColor: Colors.white.withOpacity(0.25),
            child: Icon(Icons.person, size: 50, color: Colors.white),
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
            validator: (v) => v!.isEmpty ? "Enter Email" : null,
          ),
          _buildTextField("Address", _addressController),
          _buildTextField("Place", _placeController),
          _buildTextField(
            "DOB",
            _dobController,
            readOnly: true,
            onTap: () async {
              DateTime? pickedDate = await showDatePicker(
                context: context,
                initialDate:
                    DateTime.tryParse(_dobController.text) ?? DateTime(2000),
                firstDate: DateTime(1900),
                lastDate: DateTime.now(),
              );
              if (pickedDate != null) {
                setState(() {
                  _dobController.text =
                      "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}";
                });
              }
            },
          ),
          SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _loading ? null : _saveCustomer,
              icon: Icon(Icons.save, color: Colors.black),
              label: Text(
                "Update Customer",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 247, 232, 235),
                padding: EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      builder: (context, sizingInfo) {
        bool isDesktop = sizingInfo.isDesktop;
        double screenWidth = sizingInfo.screenSize.width;
        double cardWidth = isDesktop ? 600 : double.infinity;
        double horizontalPadding = isDesktop ? (screenWidth - cardWidth) / 2 : 16;

        return Scaffold(
          extendBodyBehindAppBar: true,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            centerTitle: true,
            title: Text(
              "Edit Customer",
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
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
            child: Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: horizontalPadding,
                  vertical: 80,
                ),
                child: isDesktop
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
                            child: _buildForm(cardWidth),
                          ),
                        ),
                      )
                    : Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: _buildForm(cardWidth),
                      ),
              ),
            ),
          ),
        );
      },
    );
  }
}
