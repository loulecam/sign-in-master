class AuthenticatedService {
  DateTime? lastAuthenticated;

  bool isAuthenticated() {
    if (lastAuthenticated != null) {
      return DateTime.now().difference(lastAuthenticated!) < Duration(minutes: 5);
    }
    return false;
  }

  void setAuthenticated() {
    lastAuthenticated = DateTime.now();
  }
}