class Customer {
  final int? id;
  final String name;
  final String email;
  final String address;
  final String place;
  final String dob;
  // final String status;

  Customer({
    this.id,
    required this.name,
    required this.email,
    required this.address,
    required this.place,
    required this.dob,
    // required this.status,
  });

  factory Customer.fromJson(Map<String, dynamic> json) {
    return Customer(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      address: json['address'],
      place: json['place'],
      dob: json['dob'],
      // status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "email": email,
      "address": address,
      "place": place,
      "dob": dob,
      // "status": status,
    };
  }
}
