
import 'package:flutter/material.dart';

import '../../constant/colors.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {

  bool notification = true;
  bool darkMode = false;
  bool locationService = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),

      appBar: AppBar(
        title: const Text(
          'Settings',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ],
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              // App Language
              ListTile(
                leading: const Icon(
                  Icons.language,
                  color: AppColors.primaryColor
                ),
                title: Text(
                  'App Language',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                subtitle: Text(
                  'English',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 12),
                ),
                trailing: const Icon(
                  Icons.chevron_right,
                  size: 20,
                ),
                onTap: () {},
              ),

              const Divider(height: 1, indent: 16, endIndent: 16),

              // Notifications
              SwitchListTile(
                secondary: const Icon(
                  Icons.notifications_none,
                  color: AppColors.primaryColor,
                ),
                title: Text(
                  'Notifications',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                value: notification,
                activeColor: Colors.white,
                activeTrackColor: Colors.green,
                onChanged: (value) {
                  setState(() {
                    notification = value;
                  });
                },
              ),

              const Divider(height: 1, indent: 16, endIndent: 16),

              // Dark Mode
              SwitchListTile(
                secondary: const Icon(
                  Icons.dark_mode_outlined,
                    color: AppColors.primaryColor
                ),
                title: Text(
                  'Dark Mode',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                value: darkMode,
                activeColor: Colors.white,
                activeTrackColor: Colors.green,
                onChanged: (value) {
                  setState(() {
                    darkMode = value;
                  });
                },
              ),

              const Divider(height: 1, indent: 16, endIndent: 16),

              // Location Services
              SwitchListTile(
                secondary: const Icon(
                  Icons.location_on_outlined,
                    color: AppColors.primaryColor
                ),
                title: Text(
                  'Location Services',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                value: locationService,
                activeColor: Colors.white,
                activeTrackColor: Colors.green,
                onChanged: (value) {
                  setState(() {
                    locationService = value;
                  });
                },
              ),

              const Divider(height: 1, indent: 16, endIndent: 16),

              // Clean Cache
              ListTile(
                leading: const Icon(
                  Icons.delete_outline,
                    color: AppColors.primaryColor
                ),
                title: Text(
                  'Clean Cache',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                trailing: const Icon(
                  Icons.chevron_right,
                  size: 20,
                ),
                onTap: () {},
              ),

              const Divider(height: 1, indent: 16, endIndent: 16),

              // About App
              ListTile(
                leading: const Icon(
                  Icons.info_outline,
                    color: AppColors.primaryColor
                ),
                title: Text(
                  'About App',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                trailing: const Icon(
                  Icons.chevron_right,
                  size: 20,
                ),
                onTap: () {},
              ),

              const Divider(height: 1, indent: 16, endIndent: 16),

              // Terms & Conditions
              ListTile(
                leading: const Icon(
                  Icons.verified_user_outlined,
                    color: AppColors.primaryColor
                ),
                title: Text(
                  'Terms & Conditions',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                trailing: const Icon(
                  Icons.chevron_right,
                  size: 20,
                ),
                onTap: () {},
              ),

            ],
          ),
        ),
      ),
    );
  }
}
