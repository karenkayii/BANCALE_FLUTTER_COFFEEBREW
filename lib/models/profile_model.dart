class Profile {
  String? id;
  String name;
  String email;
  String phone;
  String address;

  Profile({
    this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.address,
  });

  // Convert a Profile into a Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'address': address,
    };
  }

  // Create a Profile from a Map
  factory Profile.fromMap(Map<String, dynamic> map) {
    return Profile(
      id: map['id'],
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      address: map['address'] ?? '',
    );
  }
}
