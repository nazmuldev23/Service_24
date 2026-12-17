import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:service_24/constant/colors.dart';
import 'package:service_24/constant/text.dart';
import 'package:service_24/view/home/choose_providers_screen.dart';
import 'package:service_24/view/notification/notifications_screen.dart';
import '../widget/banner_slider.dart';
import '../widget/custom_categories_card.dart';
import '../widget/custom_drawer.dart';
import '../widget/search_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  final List<Map<String, dynamic>> categories = [
    {'icon': Icons.cleaning_services, 'name': 'Cleaning'},
    {'icon': Icons.plumbing, 'name': 'Plumbing'},
    {'icon': Icons.electrical_services, 'name': 'Electrician'},
    {'icon': Icons.format_paint, 'name': 'Painting'},
    {'icon': Icons.home_repair_service, 'name': 'Repair'},
    {'icon': Icons.local_shipping, 'name': 'Shifting'},
    {'icon': Icons.ac_unit, 'name': 'AC Service'},
    {'icon': Icons.more_horiz, 'name': 'Others'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: IconButton(
          onPressed: () {
            scaffoldKey.currentState?.openDrawer();
            // Get.find<GlobalKey<ScaffoldState>>().currentState?.openDrawer();
          },
          icon: Icon(Icons.menu),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hello Nazmul',
              style: GoogleFonts.poppins(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Welcome to Service 24 ',
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: Colors.black,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                IconButton(onPressed: (){
                  Get.to(()=>NotificationsScreen());
                }, icon: Icon(Icons.notifications_none_outlined, color: Colors.black,size:28)),
                

                Positioned(
                  right: 15,
                  top: 15,
                  child: Container(
                    height: 6,
                    width: 6,
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      drawer: const CustomDrawer(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            spacing: 10,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomSearchBar(),
              CustomBannerSlider(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  MediumText(
                    text: 'Popular Categories',
                    fontWeight: FontWeight.w600,
                    fontSize: 18,
                    letterSpacing: 0,
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Row(
                      children: [
                        Text(
                          'SeeAll',
                          style: GoogleFonts.poppins(
                            color: AppColors.primaryColor,
                            fontSize: 16,
                          ),
                        ),
                        Icon(Icons.arrow_right),
                      ],
                    ),
                  ),
                ],
              ),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: categories.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.95,
                ),
                itemBuilder: (context, index) {
                  return CustomCategoryCard(
                    icon: categories[index]['icon'],
                    title: categories[index]['name'],
                    onTap: () {
                      Get.to(()=>ChooseProvidersScreen(title: categories[index]['name'],));
                    },
                  );
                },
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  MediumText(
                    text: 'Service Categories',
                    fontWeight: FontWeight.w600,
                    fontSize: 18,
                    letterSpacing: 0,
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Row(
                      children: [
                        Text(
                          'SeeAll',
                          style: GoogleFonts.poppins(
                            color: AppColors.primaryColor,
                            fontSize: 16,
                          ),
                        ),
                        Icon(Icons.arrow_right),
                      ],
                    ),
                  ),
                ],
              ),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: categories.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.95,
                ),
                itemBuilder: (context, index) {
                  return CustomCategoryCard(
                    icon: categories[index]['icon'],
                    title: categories[index]['name'],
                    onTap: () {
                      print(categories[index]['name']);
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
