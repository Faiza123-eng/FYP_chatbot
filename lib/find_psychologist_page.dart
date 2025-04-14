import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:math';

class FindPsychologistPage extends StatefulWidget {
  const FindPsychologistPage({super.key});

  @override
  State<FindPsychologistPage> createState() => _FindPsychologistPageState();
}

class _FindPsychologistPageState extends State<FindPsychologistPage> {
  List<Map<String, dynamic>> allPsychologists = [];
  List<Map<String, dynamic>> filteredPsychologists = [];
  Position? currentPosition;
  TextEditingController searchController = TextEditingController();
  bool locationPermissionGranted = false;
  bool sortByExperience = false;
  bool sortByRating = false;
  bool femaleOnly = false;

  String? selectedCity;
  List<String> availableCities = [];

  @override
  void initState() {
    super.initState();
    requestLocationPermission();
    fetchPsychologists();
  }

  Future<void> requestLocationPermission() async {
    var status = await Permission.location.status;
    if (!status.isGranted) {
      status = await Permission.location.request();
    }
    if (status.isGranted) {
      currentPosition = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);
      setState(() {
        locationPermissionGranted = true;
      });
      filterPsychologists();
    }
  }

  double calculateDistance(lat1, lon1, lat2, lon2) {
    const R = 6371;
    double dLat = (lat2 - lat1) * pi / 180;
    double dLon = (lon2 - lon1) * pi / 180;
    double a =
        sin(dLat / 2) * sin(dLat / 2) +
            cos(lat1 * pi / 180) * cos(lat2 * pi / 180) *
                sin(dLon / 2) * sin(dLon / 2);
    double c = 2 * atan2(sqrt(a), sqrt(1 - a));
    return R * c;
  }

  Future<void> fetchPsychologists() async {
    final snapshot = await FirebaseFirestore.instance.collection('psychologist').get();
    allPsychologists = snapshot.docs.map((doc) {
      var data = doc.data();
      return {
        ...data,
        'id': doc.id,
      };
    }).toList();

    // Get available cities from fetched psychologists
    availableCities = allPsychologists.map((p) => p['city']?.toString() ?? '').toSet().toList();
    filterPsychologists();
  }

  void filterPsychologists() {
    setState(() {
      filteredPsychologists = allPsychologists.where((psych) {
        final searchQuery = searchController.text.toLowerCase();
        final matchesName = psych['name']?.toLowerCase().contains(searchQuery) ?? false;
        final matchesCitySearch = psych['city']?.toLowerCase().contains(searchQuery) ?? false;

        final matchesCityFilter = selectedCity == null ||
            psych['city']?.toLowerCase() == selectedCity!.toLowerCase();

        // final matchesFemaleOnly = !femaleOnly ||
        //     (psych['gender']?.toLowerCase() == 'female');

        bool matchesLocation = true;
        if (locationPermissionGranted && currentPosition != null && psych['location'] != null) {
          final coords = (psych['location'] as String).split(',');
          if (coords.length == 2) {
            double lat = double.tryParse(coords[0]) ?? 0;
            double lon = double.tryParse(coords[1]) ?? 0;
            double distance = calculateDistance(
                currentPosition!.latitude, currentPosition!.longitude, lat, lon);
            matchesLocation = distance <= 20;
          }
        }

        return (matchesName || matchesCitySearch) && matchesCityFilter && matchesLocation;
      }).toList();

      if (sortByExperience) {
        filteredPsychologists.sort((a, b) =>
            (b['experience'] ?? 0).compareTo(a['experience'] ?? 0));
      } else if (sortByRating) {
        filteredPsychologists.sort((a, b) =>
            (b['ratings'] ?? 0).compareTo(a['ratings'] ?? 0));
      }
    });
  }

  void showPsychologistPopup(BuildContext context, Map<String, dynamic> psych) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        contentPadding: const EdgeInsets.all(20),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Center(
                  child: CircleAvatar(radius: 40, backgroundImage: AssetImage('assets/images/doctor.png'))),
              const SizedBox(height: 10),
              Text(psych['name'], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text('Specialization: ${psych['specialization'] ?? ''}'),
              Text('Experience: ${psych['experience'] ?? ''}'),
              Text('City: ${psych['city'] ?? ''}'),
              Text('Hospital: ${psych['hospital'] ?? ''}'),
              Text('Email: ${psych['email'] ?? ''}'),
              Text('Phone: ${psych['phone'] ?? ''}'),
              Text('Ratings: ${psych['rating'] ?? ''}'),
              Text('Timings: ${psych['timings'] ?? ''}'),
              Text('Availability: ${psych['availability_days'] ?? ''}'),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close')),
        ],
      ),
    );
  }

  Widget buildDoctorCard(Map<String, dynamic> psych) {
    return GestureDetector(
      onTap: () => showPsychologistPopup(context, psych),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Container(
          padding: const EdgeInsets.all(10),
          width: 160,
          child: Column(
            children: [
              const CircleAvatar(radius: 30, backgroundImage: AssetImage('assets/images/doctor1.jpg')),
              const SizedBox(height: 8),
              Text(psych['name'],
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis),
              Text('${psych['specialization'] ?? ''}',
                  style: const TextStyle(fontSize: 12),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center),
              Text('Experience: ${psych['experience'] ?? ''}',
                  style: const TextStyle(fontSize: 12),
                  textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Find a Psychologist'),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.sort),
            onSelected: (value) {
              setState(() {
                sortByExperience = value == 'experience';
                sortByRating = value == 'rating';
              });
              filterPsychologists();
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'experience', child: Text('Sort by Experience')),
              PopupMenuItem(value: 'rating', child: Text('Sort by Rating')),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                TextField(
                  controller: searchController,
                  decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(vertical: 15.0),
                      prefixIcon: const Icon(Icons.search),
                      hintText: 'Search by name or city...'),
                  onChanged: (val) => filterPsychologists(),
                ),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButton<String>(
                        value: selectedCity,
                        hint: const Text("Select City"),
                        isExpanded: true,
                        items: availableCities.map((city) => DropdownMenuItem(
                          value: city,
                          child: Text(city),
                        )).toList(),
                        onChanged: (val) {
                          setState(() {
                            selectedCity = val;
                          });
                          filterPsychologists();
                        },
                      ),
                    ),
                    // const SizedBox(width: 10),
                    // Checkbox(
                    //   value: femaleOnly,
                    //   onChanged: (val) {
                    //     setState(() {
                    //       femaleOnly = val ?? false;
                    //     });
                    //     filterPsychologists();
                    //   },
                    // ),
                    // // const Text("Only Female"),
                  ],
                )
              ],
            ),
          ),
          Expanded(
            child: filteredPsychologists.isEmpty
                ? const Center(child: Text('No psychologists found.'))
                : ListView(
              padding: const EdgeInsets.all(10),
              children: [
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 5),
                  child: Text('Recommended Psychologists',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                ),
                SizedBox(
                  height: 200,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: filteredPsychologists
                        .take(10)
                        .map((doc) => buildDoctorCard(doc))
                        .toList(),
                  ),
                ),
                const SizedBox(height: 20),
                const Text('All Psychologists',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                ListView.builder(
                  itemCount: filteredPsychologists.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    var doc = filteredPsychologists[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: GestureDetector(
                        onTap: () => showPsychologistPopup(context, doc),
                        child: Card(
                          elevation: 4,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15)),
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            child: Row(
                              children: [
                                const CircleAvatar(
                                  radius: 30,
                                  backgroundImage: AssetImage('assets/images/doctor2.jpg'),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(doc['name'],
                                          style: const TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold)),
                                      Text(doc['specialization'] ?? '',
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis),
                                      Text('Experience: ${doc['experience'] ?? ''}'),
                                      Text(doc['hospital'] ?? ''),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
