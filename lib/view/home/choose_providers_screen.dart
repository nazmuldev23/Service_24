
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_24/view/home/service_details_screen.dart';
import 'package:service_24/view/widget/service_card.dart';


class ChooseProvidersScreen extends StatefulWidget {
  final String title;

  const ChooseProvidersScreen({
    super.key,
    required this.title,
  });

  @override
  State<ChooseProvidersScreen> createState() =>
      _ChooseProvidersScreenState();
}

class _ChooseProvidersScreenState
    extends State<ChooseProvidersScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView.builder(
          itemCount: 20,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: InkWell(
                borderRadius: BorderRadius.circular(12),

                onTap: () {
                  Get.to(
                        () => ServiceDetailsScreen(),
                  );
                },

                child: ServiceCard(
                  name: 'Roy Electronics',
                  rating: '4.5',
                  reviews: '5',
                  distance: '2.5 k.m',
                  image:
                  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQcpqmu5CnQBfnQ816PcA548Gy0wKMtXl9GbERxVjoJxQ&s=10',
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
