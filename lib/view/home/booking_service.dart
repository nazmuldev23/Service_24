
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart' as geocoding;

import '../../constant/colors.dart';
import '../widget/Custom_button.dart';

class BookingService extends StatefulWidget {
  const BookingService({super.key});

  @override
  State<BookingService> createState() => _BookingServiceState();
}

class _BookingServiceState extends State<BookingService> {
  DateTime? selectedDate;
  String selectedTime = '10:00 AM - 12:00 PM';

  final TextEditingController noteController = TextEditingController();
  final TextEditingController locationController = TextEditingController();
  final geocoding.Geocoding geocodingService = geocoding.Geocoding();
  bool isGettingLocation = false;

  final List<String> timeSlots = [
    '10:00 AM - 12:00 PM',
    '12:00 PM - 02:00 PM',
    '02:00 PM - 04:00 PM',
    '04:00 PM - 06:00 PM',
  ];

  @override
  void dispose() {
    locationController.dispose();
    noteController.dispose();
    super.dispose();
  }

  // Get Current Location
  Future<void> getCurrentLocation() async {
    if (isGettingLocation) return;

    setState(() {
      isGettingLocation = true;
    });

    try {
      // Check GPS service
      final bool serviceEnabled =
      await Geolocator.isLocationServiceEnabled();

      if (!serviceEnabled) {
        throw Exception('Please enable your phone location.');
      }

      // Check permission
      LocationPermission permission =
      await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied) {
        throw Exception('Location permission denied.');
      }

      if (permission == LocationPermission.deniedForever) {
        await Geolocator.openAppSettings();
        throw Exception('Please allow location from app settings.');
      }

      // Get GPS position
      final Position position =
      await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );

      // Convert coordinates to address
      List<geocoding.Placemark> placemarks =
      await geocodingService.placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      String address =
          '${position.latitude}, ${position.longitude}';

      if (placemarks.isNotEmpty) {
        final place = placemarks.first;

        final parts = [
          place.street,
          place.subLocality,
          place.locality,
          place.subAdministrativeArea,
          place.administrativeArea,
          place.postalCode,
          place.country,
        ];

        final formattedAddress = parts
            .where((element) =>
        element != null && element.trim().isNotEmpty)
            .toSet()
            .join(', ');

        if (formattedAddress.isNotEmpty) {
          address = formattedAddress;
        }
      }

      if (!mounted) return;

      setState(() {
        locationController.text = address;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Location detected successfully!'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            e.toString().replaceFirst('Exception: ', ''),
          ),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isGettingLocation = false;
        });
      }
    }
  }

  // Select Date
  Future<void> selectBookingDate() async {
    final DateTime? date = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );

    if (date != null && mounted) {
      setState(() {
        selectedDate = date;
      });
    }
  }

  // Select Time
  void selectBookingTime() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: ListView(
            shrinkWrap: true,
            children: timeSlots.map((time) {
              return ListTile(
                title: Text(time),
                trailing: selectedTime == time
                    ? const Icon(
                  Icons.check,
                  color: AppColors.primaryColor,
                )
                    : null,
                onTap: () {
                  setState(() {
                    selectedTime = time;
                  });
                  Navigator.pop(context);
                },
              );
            }).toList(),
          ),
        );
      },
    );
  }

  // Confirm Booking
  void confirmBooking() {
    if (selectedDate == null) {
      showMessage('Please select a booking date.');
      return;
    }

    if (locationController.text.trim().isEmpty) {
      showMessage('Please enter your service location.');
      return;
    }

    // Booking data
    final bookingData = {
      'date': selectedDate!.toIso8601String(),
      'time': selectedTime,
      'location': locationController.text.trim(),
      'note': noteController.text.trim(),
    };

    debugPrint('Booking Data: $bookingData');

    showMessage('Booking information is ready!');
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  // Section Title
  Widget sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  // Input Decoration
  InputDecoration inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(
        color: Colors.grey.shade400,
        fontSize: 13,
      ),
      contentPadding: const EdgeInsets.all(12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: AppColors.primaryColor,
          width: 1.5,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Booking Service'),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Provider Card
            Container(
              height: 100,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.10),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(
                      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQZFSZSRY2Y2Pe6t6sRtAJ4IWBxtvZi9rWUdAAoyQOIuw&s=10',
                      height: 55,
                      width: 55,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) {
                        return Container(
                          height: 55,
                          width: 55,
                          color: Colors.grey.shade200,
                          child: const Icon(Icons.business),
                        );
                      },
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Roy Electronics',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 6),
                        Row(
                          children: [
                            Icon(
                              Icons.star,
                              color: Colors.orange,
                              size: 15,
                            ),
                            SizedBox(width: 3),
                            Text(
                              '4.3 (587)',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const Icon(
                    Icons.location_on,
                    size: 17,
                    color: AppColors.primaryColor,
                  ),
                  const SizedBox(width: 3),
                  const Text(
                    '4.5 km',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppColors.primaryColor,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Select Date
            sectionTitle('Select Date'),
            const SizedBox(height: 8),

            InkWell(
              onTap: selectBookingDate,
              child: Container(
                height: 50,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppColors.primaryColor,
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.calendar_month, size: 18),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        selectedDate == null
                            ? 'Select Date'
                            : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
                      ),
                    ),
                    const Icon(Icons.calendar_today, size: 18),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Select Time
            sectionTitle('Select Time'),
            const SizedBox(height: 8),

            InkWell(
              onTap: selectBookingTime,
              child: Container(
                height: 50,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppColors.primaryColor,
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.access_time, size: 18),
                    const SizedBox(width: 10),
                    Expanded(child: Text(selectedTime)),
                    const Icon(Icons.schedule, size: 18),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Location
            sectionTitle('Location'),
            const SizedBox(height: 8),

            TextField(
              controller: locationController,
              maxLines: 2,
              cursorColor: AppColors.primaryColor,
              decoration: inputDecoration(
                'Enter your service location...',
              ).copyWith(
                prefixIcon: const Icon(
                  Icons.location_on_outlined,
                  color: AppColors.primaryColor,
                ),
              ),
            ),

            const SizedBox(height: 10),

            InkWell(
              onTap: isGettingLocation
                  ? null
                  : getCurrentLocation,
              child: Row(
                children: [
                  if (isGettingLocation)
                    const SizedBox(
                      height: 18,
                      width: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.primaryColor,
                      ),
                    )
                  else
                    const Icon(
                      Icons.my_location,
                      size: 18,
                      color: AppColors.primaryColor,
                    ),

                  const SizedBox(width: 8),

                  Text(
                    isGettingLocation
                        ? 'Getting location...'
                        : 'Use Current Location',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryColor,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Add Note
            sectionTitle('Add Note (Optional)'),
            const SizedBox(height: 8),

            TextField(
              controller: noteController,
              maxLines: 4,
              cursorColor: AppColors.primaryColor,
              decoration: inputDecoration(
                'Any special request...',
              ),
            ),

            const SizedBox(height: 22),

            // Confirm Booking
            CustomButton(
              text: 'Confirm Booking',
              onTap: confirmBooking,
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
