class AuthRepository {
  Future<bool> authenticate(String email, String password) async {
    await Future.delayed(Duration(seconds: 5));

    const demoemail = "raufpahore@gmail.com";
    const demopassword = "123456789";

    return email == demoemail && password == demopassword;
  }
}
