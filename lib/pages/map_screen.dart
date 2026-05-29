import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final MapController _mapController = MapController();
  LatLng _defaultPosition = const LatLng(-6.2088, 106.8456);

  final List<Marker> _marker = [
    const Marker(
      point: LatLng(-6.2088, 106.8456),
      width: 40,
      height: 40,
      child: Icon(Icons.location_on, size: 40, color: Colors.red),
    ),
  ];

  final List<Map<String, dynamic>> daftarLokasi = [
    {'Nama': 'Unej', 'lat': -8.164444, 'long': 113.718361},
    {'Nama': 'Alun Alun', 'lat': -8.1689, 'long': 113.7022},
    {'Nama': 'Alun Alun', 'lat': -6.2088, 'long': 106.8456},
  ];

  List<Marker> get inputLokasi {
    return daftarLokasi.map((lokasi) {
      return Marker(
        point: LatLng(lokasi['lat'] as double, lokasi['long'] as double),
        width: 120,
        height: 70,
        alignment: Alignment.center,
        child: Column(
          mainAxisSize:
              MainAxisSize.min, 
          children: [
            const Icon(Icons.location_on, size: 35, color: Colors.blue),

            const SizedBox(height: 2),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(4),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Text(
                lokasi['Nama'],
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      );
    }).toList();
  }

  bool _isMapReady = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _dapatkanLokasi();
    });
  }

  Future<void> _dapatkanLokasi() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      log("Layanan GPS aktif: $serviceEnabled");
      if (!serviceEnabled) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("GPS mati. Silakan aktifkan GPS Anda."),
            ),
          );
        }
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      log("Status izin awal: $permission");

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          log("Izin lokasi ditolak.");
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        log("Izin ditolak permanen.");
        return;
      }

      log("Sedang mengambil lokasi...");
      Position pos = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 10),
      );

      LatLng koordinat = LatLng(pos.latitude, pos.longitude);
      log("Lokasi berhasil didapat: ${pos.latitude}, ${pos.longitude}");

      setState(() {
        _defaultPosition = koordinat;
        _marker.clear();
        _marker.add(
          Marker(
            point: _defaultPosition,
            width: 40,
            height: 40,
            child: const Icon(Icons.location_on, size: 40, color: Colors.red),
          ),
        );
      });

      if (_isMapReady) {
        _mapController.move(_defaultPosition, 15.0);
      }
    } catch (e) {
      log("Terjadi Error di _dapatkanLokasi: $e");
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Gagal mengambil lokasi: $e")));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Halaman Map")),
      body: FlutterMap(
        mapController: _mapController,
        options: MapOptions(
          initialCenter: _defaultPosition,
          initialZoom: 12,
          onMapReady: () {
            _isMapReady = true;
            _mapController.move(_defaultPosition, 15.0);
          },
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.slicing_praktikum.app',
          ),
          MarkerLayer(markers: [..._marker, ...inputLokasi]),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _dapatkanLokasi,
        child: const Icon(Icons.my_location),
      ),
    );
  }
}
