


class Customer {
  final int id;
  final String name;
  final String email;
  final String address;
  final String place;
  final String dob;
  final String createdAt;

  Customer({
    required this.id,
    required this.name,
    required this.email,
    required this.address,
    required this.place,
    required this.dob,
    required this.createdAt,
  });

  factory Customer.fromJson(Map<String, dynamic> json) {
    return Customer(
      id: json['id'] as int,
      name: json['name'] as String,
      email: json['email'] as String,
      address: json['address'] as String,
      place: json['place'] as String,
      dob: json['dob'] as String,
      createdAt: json['created_at'] as String,
    );
  }
}

