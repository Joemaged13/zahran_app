class CustomerLoginData {
  const CustomerLoginData({
    required this.id,
    required this.name,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phoneInternational,
    required this.phone,
    required this.phoneCountry,
    required this.profileImage,
    required this.emailVerified,
    required this.phoneVerified,
    required this.longitude,
    required this.latitude,
    required this.token,
    required this.fcmToken,
    this.uuid,
  });

  final int id;
  final String name;
  final String firstName;
  final String lastName;
  final String email;
  final String phoneInternational;
  final String phone;
  final String phoneCountry;
  final String profileImage;
  final bool emailVerified;
  final bool phoneVerified;
  final String? uuid;
  final String longitude;
  final String latitude;
  final String token;
  final String fcmToken;

  factory CustomerLoginData.fromJson(Map<String, dynamic> json) {
    return CustomerLoginData(
      id: json['id'] as int? ?? 0,
      name: json['name']?.toString() ?? '',
      firstName: json['first_name']?.toString() ?? '',
      lastName: json['last_name']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      phoneInternational: json['phone_international']?.toString() ?? '',
      phone: json['phone']?.toString() ?? '',
      phoneCountry: json['phone_country']?.toString() ?? '',
      profileImage: json['profile_image']?.toString() ?? '',
      emailVerified: json['email_verified'] as bool? ?? false,
      phoneVerified: json['phone_verified'] as bool? ?? false,
      uuid: json['uuid']?.toString(),
      longitude: json['longitude']?.toString() ?? '',
      latitude: json['latitude']?.toString() ?? '',
      token: json['token']?.toString() ?? '',
      fcmToken: json['fcm_token']?.toString() ?? '',
    );
  }
}