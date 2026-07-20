import 'dart:async';
import 'dart:developer';

import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

import 'package:tapeit12/features/auth/view/screens/login_forgot/login_screen.dart';
import 'package:tapeit12/features/contractor/contractor_bottom_nav/view/contractor_bottom_nav.dart';
import 'package:tapeit12/features/user/bottom_nav/view/user_bottom_nav_screen.dart';
import 'package:tapeit12/util/app_constants/app_constants.dart';
import 'package:tapeit12/util/helper/sharepreference_class.dart';

class SplashController extends GetxController {
  Timer? _timer;

  String? userLocation; // Store human-readable location

  @override
  void onInit() {
    super.onInit();
    startTimer();
    fetchUserLocation(); // Fetch location on splash
  }

  /// Start splash timer and navigate based on login status
  void startTimer() {
    log("Timer is calling ....................");
    _timer = Timer(const Duration(seconds: 2), () async {
      final logStatus =
      await SharedPreferencesClass.getValue(AppConstants.isLogIn);
      if (logStatus.toString() == 'contractorLoggedIn') {
        Get.offAllNamed(ContractorBottomNavScreen.routeName);
      } else if (logStatus == 'customerLoggedIn') {
        Get.offAllNamed(UserBottomNavScreen.routeName);
      } else {
        Get.offAllNamed(LoginScreen.routeName);
      }
    });
  }

  /// Fetch user GPS location and convert to "City, Country"
  Future<void> fetchUserLocation() async {
    try {
      Position? position = await _getCurrentPosition();
      if (position != null) {
        userLocation = await _getAddressFromCoordinates(
            position.latitude, position.longitude);
        log("User Location: $userLocation");
        SharedPreferencesClass.setValue(AppConstants.kKeyLocation, userLocation.toString());
      } else {
        log("Could not get user location");
      }
    } catch (e) {
      log("Error fetching user location: $e");
    }
  }

  /// Get GPS coordinates with permission checks
  Future<Position?> _getCurrentPosition() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      log("Location services are disabled.");
      return null;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        log("Location permission denied");
        return null;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      log("Location permissions are permanently denied.");
      return null;
    }

    return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
  }

  /// Reverse geocoding: convert coordinates to human-readable address
  Future<String?> _getAddressFromCoordinates(double lat, double lng) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(lat, lng);
      if (placemarks.isNotEmpty) {
        final place = placemarks.first;
        return "${place.locality}, ${place.country}";
      }
    } catch (e) {
      log("Error in reverse geocoding: $e");
    }
    return null;
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}
