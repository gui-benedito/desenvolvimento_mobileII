class UserProfile {
  const UserProfile({required this.name, required this.email});

  final String name;
  final String email;

  static const UserProfile empty = UserProfile(name: '', email: '');

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'name': name,
      'email': email,
    };
  }

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      name: (json['name'] as String? ?? '').trim(),
      email: (json['email'] as String? ?? '').trim(),
    );
  }
}
