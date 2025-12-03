import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../model/home_data_model.dart';

class HomeProvider extends ChangeNotifier {
  bool isLoading = false;
  String? errorMessage;
  HomeData? homeData;

  Future<void> fetchHomeData() async {
    final String url = "https://api.prosignings.online/api/home";
    //Starts Loading : this shows progress indicator till data fetches
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      // Make the POST request with the required JSON body
      final response = await http.post(
        Uri.parse(url),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"userId": "randomstring"}),
      );

      if (response.statusCode == 200) {
        // Success: Parse the JSON response into our model
        final data = jsonDecode(response.body);
        homeData = HomeData.fromJson(data);
      } else {
        // Server Error: Show the status code (e.g., 404, 500)
        errorMessage = "Failed to load: ${response.statusCode}";
      }
    } catch (e) {
      // Network Error: No internet, timeout, or bad URL
      errorMessage = "Error: $e";
    }

    // Finish loading: this hides the spinner and shows data/error
    isLoading = false;
    notifyListeners();
  }
}
