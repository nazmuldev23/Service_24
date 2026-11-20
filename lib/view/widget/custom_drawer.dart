import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:service_24/view/settings/settings_screen.dart';

import '../../constant/colors.dart';
import '../my_bookings/my_bookings_screen.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.primaryColor, Colors.black87],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Column(
                  spacing: 10,
                  children: [
                    CircleAvatar(
                      radius: 30,
                      child: Icon(Icons.person, size: 35),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Nazmul Hossain',
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'nazmulahmed4747@gmail.com',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.language, color: AppColors.primaryColor),
            title: Text(
              'App Language',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            subtitle: Text(
              'English',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontSize: 12),
            ),
            trailing: const Icon(Icons.chevron_right, size: 20),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.event_available, color: AppColors.primaryColor),
            title: Text('My Bookings', style: Theme.of(context).textTheme.titleMedium),
            trailing: const Icon(Icons.chevron_right, size: 20),
            onTap: () {
              Get.to(()=>MyBookingsScreen());
            },
          ),
          ListTile(
            leading: const Icon(Icons.settings, color: AppColors.primaryColor),
            title: Text(
              'Settings',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            trailing: const Icon(Icons.chevron_right, size: 20),
            onTap: () {
              Get.to(() => SettingsScreen());
            },
          ),
          ListTile(
            leading: const Icon(
              Icons.support_agent_outlined,
              color: AppColors.primaryColor,
            ),
            title: Text(
              'Help & Support',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            trailing: const Icon(Icons.chevron_right, size: 20),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          // About App
          ListTile(
            leading: const Icon(
              Icons.info_outline,
              color: AppColors.primaryColor,
            ),
            title: Text(
              'About App',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            trailing: const Icon(Icons.chevron_right, size: 20),
            onTap: () {},
          ),

          // Terms & Conditions
          ListTile(
            leading: const Icon(
              Icons.verified_user_outlined,
              color: AppColors.primaryColor,
            ),
            title: Text(
              'Terms & Conditions',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            trailing: const Icon(Icons.chevron_right, size: 20),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: Text(
              'Logout',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            onTap: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}
