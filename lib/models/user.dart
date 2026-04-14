class UserProfile {
  final String name;
  final String avatarUrl;

  UserProfile({required this.name, required this.avatarUrl});
}

// dummy
final dummyUser = UserProfile(
  name: "Nguyễn Khánh",
  avatarUrl: "https://via.placeholder.com/150",
);