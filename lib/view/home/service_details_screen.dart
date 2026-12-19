import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_24/view/home/booking_service.dart';

import '../../constant/colors.dart';
import '../widget/Custom_button.dart';

class ServiceDetailsScreen extends StatefulWidget {
  const ServiceDetailsScreen({super.key});

  static const Color primaryColor = Color(0xFF00C853);

  @override
  State<ServiceDetailsScreen> createState() => _ServiceDetailsScreenState();

  static Widget _serviceItem(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: primaryColor, size: 19),
          const SizedBox(width: 9),
          Text(
            title,
            style: const TextStyle(fontSize: 16, color: Colors.black87),
          ),
        ],
      ),
    );
  }
}

class _ServiceDetailsScreenState extends State<ServiceDetailsScreen> {

  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F5F3),
      body: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Service Image
            Stack(
              children: [
                Image.asset(
                  'assets/images/ac.png',
                  height: 250,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),

                // Back Button
                Positioned(
                  top: 15,
                  left: 15,
                  child: CircleAvatar(
                    backgroundColor: Colors.black54,
                    child: IconButton(
                      onPressed: () {
                        Get.back();
                      },
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                    ),
                  ),
                ),

                // Favorite Button
                Positioned(
                  top: 15,
                  right: 15,
                  child: CircleAvatar(
                    backgroundColor: Colors.black54,
                    child: IconButton(
                      onPressed: () {
                        setState(() {
                          isFavorite = !isFavorite;
                        });
                      },
                      icon: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: isFavorite ? Colors.red : Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            // Service Information
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  const Text(
                    'A/C Care Service',
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Rating and Distance
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.orange, size: 21),
                      const SizedBox(width: 5),
                      const Text(
                        '4.6 (642 reviews)',
                        style: TextStyle(fontSize: 14, color: Colors.black87),
                      ),

                      const Spacer(),

                      const Icon(
                        Icons.location_on_outlined,
                        color: AppColors.primaryColor,
                        size: 19,
                      ),
                      const SizedBox(width: 3),
                      const Text(
                        '2.6 km',

                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryColor,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  // Description
                  const Text(
                    'Professional AC service at affordable price.',
                    style: TextStyle(
                      fontSize: 16,
                      height: 1.4,
                      color: Colors.black87,
                    ),
                  ),

                  const SizedBox(height: 15),

                  // Service List
                  ServiceDetailsScreen._serviceItem('AC Repair'),
                  ServiceDetailsScreen._serviceItem('AC Cleaning'),
                  ServiceDetailsScreen._serviceItem('AC Installation'),

                  const SizedBox(height: 15),

                  // Price
                  const Row(
                    children: [
                      Icon(Icons.currency_exchange, size: 21),
                      SizedBox(width: 7),
                      Text(
                        '500 - 1,000',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  // Book Now Button
                  CustomButton(text: 'Book Now', onTap: () {
                    Get.to(
                        () => BookingService(),
                  );
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
