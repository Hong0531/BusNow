import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';
import '../config/app_config.dart';

class RouteAnyang extends StatefulWidget {
  const RouteAnyang({Key? key}) : super(key: key);

  @override
  // ignore: library_private_types_in_public_api
  _RouteAnyangState createState() => _RouteAnyangState();
}

class _RouteAnyangState extends State<RouteAnyang> {
  final Completer<GoogleMapController> _controller = Completer();
  List<Marker> _markers = [];
  Timer? _timer;
  final Set<Polyline> _polyline = {};
  final List<Widget> _listMessages = [];

  // Anyang Station
  // ignore: prefer_const_constructors
  static final LatLng anyangLating = LatLng(
    37.4003,
    126.9243,
  );

  // College
  // ignore: prefer_const_declarations
  static final LatLng collegeLating = const LatLng(
    37.4024,
    126.9305,
  );

  var userMessage = '';

  // list of locations to display polylines
  List<LatLng> latLen = [
    const LatLng(37.4024, 126.9306),
    const LatLng(37.4023, 126.9304),
    const LatLng(37.4021, 126.9303),
    const LatLng(37.4020, 126.9302),
    const LatLng(37.4019, 126.9299),
  ];

  @override
  void initState() {
    super.initState();
    setUpMessage();
    _markers = [
      Marker(
        markerId: const MarkerId('Anyang Station'),
        position: anyangLating,
        infoWindow: const InfoWindow(title: 'Anyang Station'),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
      ),
      Marker(
        markerId: const MarkerId('Daelim University College'),
        position: collegeLating,
        infoWindow: const InfoWindow(title: 'Daelim University College'),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
      ),
    ];
    updateBusLocations();
    _polyline.add(Polyline(
        polylineId: const PolylineId('Dir Anyang'),
        points: latLen,
        color: Colors.green,
        width: 10,
        endCap: Cap.roundCap));
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void updateBusLocations() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      updateBusLocation();
    });
  }

  Future<void> updateBusLocation() async {
    // check gps permission
    // ignore: unused_local_variable
    LocationPermission permission = await Geolocator.requestPermission();
    final url = Uri.parse(AppConfig.gpsOutputEndpoint);

    try {
      final response = await http.post(url, body: {'bid': '1'});

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final latitude = double.parse(data[0]['x']);
        final longitude = double.parse(data[0]['y']);
        final updatedMarker = Marker(
          markerId: const MarkerId('Bus Marker'),
          position: LatLng(latitude, longitude),
          infoWindow: const InfoWindow(title: 'Bus Marker'),
          onTap: () {},
        );

        final stnDistance = Geolocator.distanceBetween(
          latitude,
          longitude,
          anyangLating.latitude,
          anyangLating.longitude,
        );

        final ducDistance = Geolocator.distanceBetween(
          latitude,
          longitude,
          collegeLating.latitude,
          collegeLating.longitude,
        );

        // is bus located in 50 meters with Destination
        bool nearDes = stnDistance < 100;
        // is bus located in 50 meters with College
        bool nearCol = ducDistance < 30;

        setState(() {
          _markers
              .removeWhere((marker) => marker.markerId.value == 'Bus Marker');
          _markers.add(updatedMarker);
          String? newMessage;

          if (nearDes) {
            newMessage = 'Bus is located near by Anyang Station';
          } else if (nearCol) {
            newMessage = 'Bus is located near by Daelim University College';
          }

          if (newMessage != null && newMessage != userMessage) {
            userMessage = newMessage;
            _listMessages.add(ListTile(
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  Text(
                    DateFormat('HH:mm').format(DateTime.now()),
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  const SizedBox(height: 8),
                  Text(userMessage),
                  const SizedBox(height: 8),
                  const Divider(
                    color: Colors.black87,
                    height: 1,
                  )
                ],
              ),
            ));
          }
        });
        debugPrint('[CHANGED] : $latitude, $longitude, $nearDes');
      }
    } catch (error) {
      debugPrint('[ERROR] : $error');
    }
  }

  // ignore: unused_element
  void _updateMarker(MarkerId markerId, LatLng position) async {
    setState(() {
      _markers.add(Marker(
        markerId: markerId,
        position: position,
        icon: BitmapDescriptor.defaultMarker,
      ));
    });

    // Update the camera position to the new marker
    final GoogleMapController controller = await _controller.future;
    controller.animateCamera(
      CameraUpdate.newLatLng(position),
    );
  }

  void _resetCameraPosition() async {
    final GoogleMapController controller = await _controller.future;
    controller.animateCamera(
      CameraUpdate.newCameraPosition(
        const CameraPosition(
          target: LatLng(37.40135, 126.9274),
          zoom: 16,
        ),
      ),
    );
  }

  void setUpMessage() {
    _listMessages.add(ListTile(
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),
          Text(
            DateFormat('HH:mm').format(DateTime.now()), // Display current time
            style: const TextStyle(
              fontSize: 12,
              color: Colors.red,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text('[SYSTEM] : Start bus location lookup'),
          const SizedBox(height: 8),
          const Divider(
            color: Colors.black87,
            height: 1,
          )
        ],
      ),
    ));
  }

  void _onFloatingActionButtonPressed() async {
    final GoogleMapController controller = await _controller.future;
    final LatLng position = _markers.last.position;
    controller.animateCamera(
      CameraUpdate.newLatLng(position),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Route Anyang'),
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
          actions: [
            IconButton(
                onPressed: _resetCameraPosition,
                icon: const Icon(Icons.cameraswitch_rounded))
          ],
        ),
        body: Column(
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height / 2.5,
              child: GoogleMap(
                initialCameraPosition: const CameraPosition(
                  target: LatLng(37.40135, 126.9274),
                  zoom: 16,
                ),
                onMapCreated: (GoogleMapController controller) {
                  _controller.complete(controller);
                },
                mapType: MapType.normal,
                markers: Set<Marker>.from(_markers),
                myLocationEnabled: true,
                myLocationButtonEnabled: true,
                polylines: _polyline,
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: _listMessages.length <= 5 ? _listMessages.length : 5,
                itemBuilder: (context, index) {
                  final reversedIndex = _listMessages.length - 1 - index;
                  return _listMessages[reversedIndex];
                },
              ),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: _onFloatingActionButtonPressed,
          child: const Icon(Icons.lock_reset_outlined),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      ),
    );
  }
}
