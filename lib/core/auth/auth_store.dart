class AuthStore {
  static final List<AppUser> _users = [];

  static List<AppUser> get users => _users;
  static AppUser? currentUser;
  static bool register(AppUser user) {
    final isEmailExist = _users.any(
      (u) => u.email.toLowerCase() == user.email.toLowerCase(),
    );

    if (isEmailExist) {
      return false;
    }

    _users.add(user);
    return true;
  }

  static AppUser? login(String email, String password) {
    try {
      final user = _users.firstWhere(
        (u) =>
            u.email.toLowerCase() == email.toLowerCase() &&
            u.password == password,
      );
      currentUser = user;
      return user;
    } catch (e) {
      return null;
    }
  }
}

class AppUser {
  final String fullName;
  final String email;
  final String password;
  final String gender;
  final String phone;

  AppUser({
    required this.fullName,
    required this.email,
    required this.password,
    required this.gender,
    required this.phone,
  });
}
