
import 'package:flutter/material.dart';
import 'package:service_24/constant/colors.dart';

class ServiceCard extends StatelessWidget {
  final String name;
  final String rating;
  final String reviews;
  final String distance;
  final String image;
  final VoidCallback? onCall;
  final VoidCallback? onTap;

  const ServiceCard({
    super.key,
    required this.name,
    required this.rating,
    required this.reviews,
    required this.distance,
    required this.image,
    this.onCall,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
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
                image,
                height: 48,
                width: 48,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  height: 48,
                  width: 48,
                  color: Colors.grey.shade200,
                  child: Icon(Icons.business,color: AppColors.primaryColor,),
                ),
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Row(
                    children: [
                      const Icon(
                        Icons.star,
                        color: Colors.orange,
                        size: 15,
                      ),
                      const SizedBox(width: 3),
                      Text(
                        '$rating ($reviews reviews)',
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 3),

                  Row(
                    children: [
                      const Icon(
                        Icons.location_on,
                        size: 13,
                        color: AppColors.primaryColor,
                      ),
                      const SizedBox(width: 3),
                      Text(
                        distance,
                        style: const TextStyle(
                          fontSize: 11,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(width: 8),

            InkWell(
              onTap: onCall,
              borderRadius: BorderRadius.circular(30),
              child: Container(
                height: 38,
                width: 38,
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.call,
                  color: Colors.green,
                  size: 19,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
