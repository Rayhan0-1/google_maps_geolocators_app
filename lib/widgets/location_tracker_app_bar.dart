import 'package:flutter/material.dart';

class LocationTrackerAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const LocationTrackerAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.blue,
      title: Text(
        'Real-Time Location Tracker',
        style: TextStyle(
            color: Colors.white,
        fontFamily: 'Times New Roman'),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}