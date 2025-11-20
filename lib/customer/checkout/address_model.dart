enum AddressType { home, train }

class Address {
  final String id;
  final AddressType type;
  final String customerName;
  final String phoneNumber;
  final String? address; // For home address
  final String? doorNo;  // For home address
  final String? city;    // For home address
  final String? stationName; // For train address
  final String? compartment; // For train address
  final bool isDefault;
  final bool isEnabled;

  Address({
    required this.id,
    required this.type,
    required this.customerName,
    required this.phoneNumber,
    this.address,
    this.doorNo,
    this.city,
    this.stationName,
    this.compartment,
    this.isDefault = false,
    this.isEnabled = true,
  });

  // Helper method to get display address
  String get displayAddress {
    if (type == AddressType.home) {
      return '${address ?? ''}, ${doorNo ?? ''}, ${city ?? ''}';
    } else {
      return '${stationName ?? ''}, ${compartment ?? ''}';
    }
  }

  // Convert to map for storage
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'type': type.toString(),
      'customerName': customerName,
      'phoneNumber': phoneNumber,
      'address': address,
      'doorNo': doorNo,
      'city': city,
      'stationName': stationName,
      'compartment': compartment,
      'isDefault': isDefault,
      'isEnabled': isEnabled,
    };
  }

  // Create from map
  factory Address.fromMap(Map<String, dynamic> map) {
    return Address(
      id: map['id'],
      type: map['type'] == 'AddressType.train' 
          ? AddressType.train 
          : AddressType.home,
      customerName: map['customerName'],
      phoneNumber: map['phoneNumber'],
      address: map['address'],
      doorNo: map['doorNo'],
      city: map['city'],
      stationName: map['stationName'],
      compartment: map['compartment'],
      isDefault: map['isDefault'] ?? false,
      isEnabled: map['isEnabled'] ?? true,
    );
  }

  Address copyWith({
    String? id,
    AddressType? type,
    String? customerName,
    String? phoneNumber,
    String? address,
    String? doorNo,
    String? city,
    String? stationName,
    String? compartment,
    bool? isDefault,
    bool? isEnabled,
  }) {
    return Address(
      id: id ?? this.id,
      type: type ?? this.type,
      customerName: customerName ?? this.customerName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      address: address ?? this.address,
      doorNo: doorNo ?? this.doorNo,
      city: city ?? this.city,
      stationName: stationName ?? this.stationName,
      compartment: compartment ?? this.compartment,
      isDefault: isDefault ?? this.isDefault,
      isEnabled: isEnabled ?? this.isEnabled,
    );
  }
}
