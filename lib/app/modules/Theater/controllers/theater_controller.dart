import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:xxiapp/app/data/models/theater_models.dart';

class TheaterController extends GetxController {
  final currentLocation = 'Mencari lokasi...'.obs;
  final isLoading = false.obs;
  
  final RxList<TheaterModel> theaterList = <TheaterModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _getCurrentLocation();
    _fetchTheaters();
  }

  Future<void> _getCurrentLocation() async {
    isLoading.value = true;
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          currentLocation.value = 'Izin lokasi ditolak';
          isLoading.value = false;
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        currentLocation.value = 'Izin lokasi ditolak permanen';
        isLoading.value = false;
        return;
      }

      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        String? city = placemarks[0].subAdministrativeArea; 
        String? administrativeArea = placemarks[0].administrativeArea;
        
        currentLocation.value = (city ?? administrativeArea ?? "Lokasi tidak dikenal").toUpperCase();
      } else {
        currentLocation.value = 'Lokasi tidak ditemukan';
      }
    } catch (e) {
      currentLocation.value = 'Error: ${e.toString()}';
      Get.snackbar(
        'Error Lokasi',
        'Gagal mendapatkan lokasi: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void _fetchTheaters() {
    var dummyData = [
      TheaterModel(name: 'XI CINEMA', availableMovies: ['Dune: Part Two', 'Godzilla x Kong']),
      TheaterModel(name: 'PONDOK KELAPA 21', availableMovies: ['Agak Laen', 'Exhuma']),
      TheaterModel(name: 'CGV', availableMovies: ['Kung Fu Panda 4', 'Dune: Part Two']),
      TheaterModel(name: 'CINEPOLIS', availableMovies: ['Agak Laen']),
      TheaterModel(name: 'CP MALL', availableMovies: ['Godzilla x Kong', 'Exhuma']),
      TheaterModel(name: 'HERMES', availableMovies: ['Siksa Kubur', 'Badarawuhi']),
    ];
    
    theaterList.assignAll(dummyData);
  }
}
