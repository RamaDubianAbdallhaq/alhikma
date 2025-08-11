// end_point.dart

const String baseurl = "https://school-managment-app-tqbh.onrender.com/";

String? token = "";
String? refreshToken = "";
String? id = "";
String? fcm_token = "";
String? role = "";

void setToken(String newToken) {
  token = newToken;
}

void setRefreshToken(String newRefreshToken) {
  refreshToken = newRefreshToken;
}
