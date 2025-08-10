import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

const LatLng currentLocation = LatLng(13.0843007, 80.2704622);

class TransportationPage extends StatefulWidget {
  const TransportationPage({super.key});

  @override
  _TransportationPageState createState() => _TransportationPageState();
}

class _TransportationPageState extends State<TransportationPage> {
  late GoogleMapController _mapController;
  final Map<String, Marker> _markers = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Transportation'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Add SizedBox to move everything down
            const SizedBox(
                height:
                    90), // Adjust this value to shift the whole content down

            // Live Tracking Text
            const Text(
              'Live Tracking:',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16), // Add some space between text and map

            // Map Widget
            Align(
              alignment: const Alignment(0, 0),
              child: SizedBox(
                height: 300, // Set desired height for map
                width: 300, // Set desired width for map
                child: GoogleMap(
                  initialCameraPosition: const CameraPosition(
                    target: currentLocation,
                    zoom: 10,
                  ),
                  onMapCreated: (controller) {
                    _mapController = controller;
                    // Add a marker after the map has been created
                    addMarker('test', currentLocation);
                  },
                  markers: _markers.values.toSet(),
                ),
              ),
            ),

            const SizedBox(height: 20), // Space between map and the time box

            // Remaining Time Box
            Center(
              child: Container(
                padding: const EdgeInsets.all(16),
                width: double.infinity, // Make the box fill the available width
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.5),
                      spreadRadius: 5,
                      blurRadius: 7,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: const Text(
                  'Remaining Time of Arrival: 15 min',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void addMarker(String id, LatLng location) {
    setState(() {
      // Add or update the marker in the map
      _markers[id] = Marker(
        markerId: MarkerId(id),
        position: location,
        infoWindow: const InfoWindow(title: 'Current Location'),
      );
    });
  }
}
