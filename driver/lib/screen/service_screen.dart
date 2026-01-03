import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:convert';
import 'package:intl/intl.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import '../config/app_config.dart';

/*
  [!CAUTION!] : When you create a project, type it in the terminal (get dependencies)

  flutter pub add geolocator
  flutter pub add http
  flutter pub add intl
*/

/*
  [!CAUTION!] : on Android device, add this in ===> android/app/src/main/res/AndroidManifest.xml

  <uses-permission android:name="android.permission.INTERNET" />
  <uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
  <uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
*/

/*
  [!CAUTION!] : on IOS device, add this in ===> ios/Runner/Info.plist

  <key>NSLocationWhenInUseUsageDescription</key>
  <string>using precise location</string>

  <key>NSLocationAlwaysAndWhenInUseUsageDescription</key>
  <string>using approximate location</string>
*/

class ServiceScreen extends StatefulWidget {
  const ServiceScreen({Key? key}) : super(key: key);

  @override
  State<ServiceScreen> createState() => _ServiceScreenState();
}

class _ServiceScreenState extends State<ServiceScreen> {
  Timer? _timer;
  String _selectedButton = ''; // Variable to keep track of the selected button

  // when the button pressed
  void _onButtonPressed(String buttonValue, int stationId) {
    setState(() {
      if (_selectedButton == buttonValue) {
        _selectedButton = '';
        debugPrint('[LOG] : $buttonValue CANCELLED.');
        // when the button cancelled, stop timer(stop send coordinates)
        _timer?.cancel();
      } else {
        _selectedButton = buttonValue;
        debugPrint('[LOG] : $buttonValue SELECTED. Station ID: $stationId');
        // Start to send coordinates to server every 3 seconds
        _timer = Timer.periodic(const Duration(seconds: 3), (Timer timer) {
          sendLocationToServer(stationId);
        });
      }
    });
  }

  // list that has station info
  List<List<dynamic>> stations = [
    ['ROUTE ANYANG', 1],
    ['ROUTE BEOMGYE', 2],
  ];

  //send coordinates method
  Future<void> sendLocationToServer(int idValue) async {
    // check gps permission
    // ignore: unused_local_variable
    LocationPermission permission = await Geolocator.requestPermission();
    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
    // get marked time
    DateTime now = DateTime.now();
    // 아직 어떤 노선을 표시할지 정하는 부분이 없으므로 임시로 입력
    int bid = idValue;
    // dateTime format
    String formattedTime = DateFormat('yyyy-MM-dd HH:mm:ss').format(now);
    // http
    final url = Uri.parse(AppConfig.gpsInputEndpoint);
    // Create a JSON object with the data to be sent
    Map<String, dynamic> sendData = {
      'bid': bid,
      'x': position.latitude.toString(),
      'y': position.longitude.toString(),
      'time': formattedTime,
    };
    // Convert the data to JSON format
    final jsonData = jsonEncode(sendData);
    // try connection
    try {
      final response = await http.post(url, body: jsonData);
      // check connection status
      if (response.statusCode == 200) {
        var data = jsonDecode(jsonEncode(response.body));
        debugPrint('[SUCCESS] : $data');
      }
    } catch (error) {
      debugPrint('[ERROR] : $error');
    }
  }

  // get route info for send
  Widget _buildButton(String buttonValue, int stationId) {
    bool isButtonSelected = _selectedButton == buttonValue;
    bool isOtherButtonDisabled =
        _selectedButton.isNotEmpty && !isButtonSelected;

    return SizedBox(
      width: 250.0,
      height: 250.0,
      child: ElevatedButton(
        onPressed: isOtherButtonDisabled
            ? null
            : () => _onButtonPressed(buttonValue, stationId),
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 32.0),
          minimumSize: const Size(250.0, 250.0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          // if button is seleted, change button's color to grey
          // ignore: deprecated_member_use
          primary: isButtonSelected ? Colors.green : Colors.blue,
        ),
        child: Text(
          buttonValue,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 30.0),
        ),
      ),
    );
  }

  // UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Route Service'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildButton('${stations[0][0]}', stations[0][1]),
            const SizedBox(height: 16),
            _buildButton('${stations[1][0]}', stations[1][1]),
          ],
        ),
      ),
    );
  }
}
