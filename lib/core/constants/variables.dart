import 'package:shared_preferences/shared_preferences.dart';

class Variables {
  // static String? baseUrl;
  //
  // static Future<void> saveBaseUrl(String url) async {
  //   final prefs = await SharedPreferences.getInstance();
  //   await prefs.setString('BaseUrl', url);
  // }
  //
  // // Method to load baseUrl from SharedPreferences
  // static Future<void> loadBaseUrl() async {
  //   final prefs = await SharedPreferences.getInstance();
  //   baseUrl = prefs.getString('BaseUrl');
  // }

  static const String baseUrl = 'http://10.0.2.2:8000/api'; // android emulator
  // static const String baseUrl = 'http://127.0.0.1:8000/api'; // ios emulator
  // static const String baseUrl = 'http://127.0.0.1:7070/api'; //chrome linux
  // static const String baseUrl = 'https://3918-114-5-221-211.ngrok-free.app/api';

  static const String googleMapsApiKey =
      "AIzaSyDLFoYe8qMBjMoLyjx7ZKEF8JQsZp6E8cY";
  static const String openRouteServiceApiKey =
      "5b3ce3597851110001cf6248fa81f9f4dafa4f80b2f3a87410370280";
}

// const String googleMapsApiKey = "AIzaSyDLFoYe8qMBjMoLyjx7ZKEF8JQsZp6E8cY";
