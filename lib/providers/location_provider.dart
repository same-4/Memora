import 'package:flutter/material.dart';

class LocationProvider
    extends ChangeNotifier {

  double latitude = 0.0;
  double longitude = 0.0;

  String locationName = "";

  void setLocation({

    required double lat,
    required double lng,
    required String name,

  }) {

    latitude = lat;
    longitude = lng;

    locationName = name;

    notifyListeners();
  }
}