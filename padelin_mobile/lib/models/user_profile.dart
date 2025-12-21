class UserProfile {
  final String username;
  final String email;
  final String phoneNumber;
  final String hobbies;
  final String description;
  final String? profilePictureUrl;

  const UserProfile({
    required this.username,
    required this.email,
    required this.phoneNumber,
    required this.hobbies,
    required this.description,
    this.profilePictureUrl,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      username: (json['username'] ?? '').toString(),
      email: (json['email'] ?? '').toString(),
      phoneNumber: (json['phone_number'] ?? '').toString(),
      hobbies: (json['hobbies'] ?? '').toString(),
      description: (json['description'] ?? '').toString(),
      profilePictureUrl: json['profile_picture_url']?.toString(),
    );
  }
}
