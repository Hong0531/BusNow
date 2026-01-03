import 'package:flutter/material.dart';
import 'package:hkt_2023_user_service/screen/login_screen.dart';
import 'package:hkt_2023_user_service/screen/service_screen.dart';

/*
  [!CAUTION!] : For use GPS service and Google Maps API, type it in the terminal (get dependencies)

  flutter pub add geolocator
  flutter pub add http
  flutter pub add intl
  flutter pub add google_maps_flutter

*/

/*
  [!CAUTION!] : If you want upgrade all of pubspec.yaml's imports, type it in the terminal (Different with flutter upgrade)

  flutter pub uprade --major-versions

*/

/*
  [!CAUTION!] : For use GPS service on Android device, add this in ===> android/app/src/main/res/AndroidManifest.xml

  <uses-permission android:name="android.permission.INTERNET" />
  <uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
  <uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />

*/

/*
  [!CAUTION!] : If you want to use Google Maps Api on Android Project, add this in ===> android/app/src/main/AndroidManifest.xml

  <meta-data
      android:name="com.google.android.geo.API_KEY"
      android:value="YOUR_GOOGLE_MAPS_API_KEY" />

  ⚠️ API 키는 lib/config/app_config.dart 파일에서 설정하거나
     AndroidManifest.xml에 직접 입력하세요.

*/

/*
  [!CAUTION!] : If you want to use Google Maps Api on IOS Project, add this in ===> ios/Runner/AppDelegate.swift

  -> Bool {
    ==================== ↓ Type this !!!!!! ↓ ==========================
    GMSServices.provideAPIKey("YOUR_GOOGLE_MAPS_API_KEY")
    ==================== ↑ Type this !!!!!! ↑ ==========================

    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
    }

  ⚠️ API 키는 lib/config/app_config.dart 파일에서 설정하거나
     AppDelegate.swift에 직접 입력하세요.

*/

/*
  [!CAUTION!] : For use GPS service on IOS device, add this in ===> ios/Runner/Info.plist

  <key>NSLocationWhenInUseUsageDescription</key>
  <string>using precise location</string>

  <key>NSLocationAlwaysAndWhenInUseUsageDescription</key>
  <string>using approximate location</string>

*/

void main() {
  // lets run our app
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      // this is bringing us to the LoginPage first
      home: ServiceScreen(),
    );
  }
}
