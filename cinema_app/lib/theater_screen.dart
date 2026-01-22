import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Import ini untuk SystemUiOverlayStyle
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_fonts/google_fonts.dart';

class TheaterScreen extends StatefulWidget {
  const TheaterScreen({Key? key}) : super(key: key);

  @override
  _TheaterScreenState createState() => _TheaterScreenState();
}

class _TheaterScreenState extends State<TheaterScreen> {
  String _currentCity = 'Loading...';
  bool _isLoading = true;

  // Daftar bioskop (dummy data)
  final List<String> theaters = [
    'XI CINEMA',
    'PONDOK KELAPA 21',
    'CGV',
    'CINEPOLIS',
    'CP MALL',
    'HERMES',
  ];

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  // --- Logika Geolocator & Geocoding ---
  Future<void> _getCurrentLocation() async {
    setState(() {
      _isLoading = true;
      _currentCity = 'Loading...';
    });

    try {
      // 1. Cek Izin
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          setState(() {
            _currentCity = 'Izin lokasi ditolak';
            _isLoading = false;
          });
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        setState(() {
          _currentCity = 'Izin lokasi ditolak permanen';
          _isLoading = false;
        });
        return;
      }

      // 2. Dapatkan Posisi Saat Ini
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      // 3. Ubah Koordinat menjadi Nama Lokasi (Geocoding)
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        // 'subAdministrativeArea' biasanya adalah Kota/Kabupaten
        String? city = placemarks[0].subAdministrativeArea;
        setState(() {
          _currentCity = city ?? 'Lokasi tidak diketahui';
          _isLoading = false;
        });
      }
    } catch (e) {
      print('Error getting location: $e');
      setState(() {
        _currentCity = 'Gagal mendapatkan lokasi';
        _isLoading = false;
      });
    }
  }
  // --- Akhir Logika ---

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Background body putih
      // --- AppBar Diperbarui Sesuai Desain ---
      appBar: AppBar(
        // Mengatur style status bar (jam, baterai) menjadi putih
        systemOverlayStyle: SystemUiOverlayStyle.light,
        title: Text(
          'THEATER',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            color: Colors.white, // Warna teks putih
          ),
        ),
        // Warna background AppBar gelap (sesuai contoh desain)
        backgroundColor: const Color(0xFF3A3F51),
        elevation: 1, // Sedikit shadow
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios,
            color: Colors.white,
          ), // Ikon putih
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      // --- Akhir Perubahan AppBar ---
      body: Column(
        children: [
          // Bagian Lokasi
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: Row(
              children: [
                const Icon(
                  Icons.location_on,
                  color: Color(0xFF3A3F51),
                  size: 28,
                ),
                const SizedBox(width: 12),
                _isLoading
                    ? const CircularProgressIndicator(color: Color(0xFF3A3F51))
                    : Text(
                        _currentCity.toUpperCase(),
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                const Spacer(),
                IconButton(
                  onPressed: _getCurrentLocation,
                  icon: const Icon(Icons.refresh, color: Color(0xFF3A3F51)),
                ),
              ],
            ),
          ),

          // Daftar Bioskop (Accordion)
          Expanded(
            child: ListView.builder(
              itemCount: theaters.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Card(
                    elevation: 2,
                    shadowColor: Colors.grey[200],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ExpansionTile(
                      shape: RoundedRectangleBorder(
                        // Hapus border saat dibuka
                        borderRadius: BorderRadius.circular(12),
                      ),
                      collapsedShape: RoundedRectangleBorder(
                        // Hapus border saat ditutup
                        borderRadius: BorderRadius.circular(12),
                      ),
                      title: Text(
                        theaters[index],
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      children: [
                        // Isi dari accordion, misal jam tayang
                        ListTile(title: Text('14:30 - Studio 1'), onTap: () {}),
                        ListTile(title: Text('17:00 - Studio 2'), onTap: () {}),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
