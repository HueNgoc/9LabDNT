import 'dart:async';

import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;
import 'package:geolocator/geolocator.dart';

class LocationFailure implements Exception {
  const LocationFailure(this.message);

  final String message;
}

Future<Position> readDeviceLocation() async {
  if (!kIsWeb) {
    if (!await Geolocator.isLocationServiceEnabled()) {
      throw const LocationFailure(
        'Vị trí đang tắt. Hãy bật dịch vụ vị trí hoặc tìm theo thành phố.',
      );
    }
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.deniedForever) {
      throw const LocationFailure(
        'Hãy cấp quyền vị trí cho Clima trong cài đặt thiết bị.',
      );
    }
    if (permission == LocationPermission.denied) {
      throw const LocationFailure(
        'Bạn chưa cấp quyền vị trí. Bạn vẫn có thể tìm theo thành phố.',
      );
    }
  }

  const timeLimit = Duration(seconds: 18);
  final LocationSettings settings;
  if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
    settings = AndroidSettings(
      accuracy: LocationAccuracy.high,
      forceLocationManager: true,
      timeLimit: timeLimit,
    );
  } else {
    settings = const LocationSettings(
      accuracy: LocationAccuracy.medium,
      timeLimit: timeLimit,
    );
  }

  try {
    return await Geolocator.getCurrentPosition(locationSettings: settings);
  } on TimeoutException {
    throw const LocationFailure(
      'Không lấy được tọa độ. Hãy kiểm tra vị trí hoặc tìm theo thành phố.',
    );
  }
}
