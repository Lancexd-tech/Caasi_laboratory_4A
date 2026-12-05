import 'package:Caasi_mobprog_4A/constants.dart';
import 'package:Caasi_mobprog_4A/screens/newsfeed_screen.dart';
import 'package:Caasi_mobprog_4A/screens/notification_screen.dart';
import 'package:Caasi_mobprog_4A/screens/profile_screen.dart';
import 'package:material_ui/material_ui.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<String> _titles = const [
    'Caasifyp',

    'Notifications',

    'Lance R. Caasi',
  ];

  // Fix: Removed 'const' from List<Widget>, added 'const' to individual screens

  final List<Widget> _screens = [
    const NewsfeedScreen(),

    const NotificationScreen(),

    const ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorScheme.surface,

        elevation: 0,

        title: Text(
          _titles[_selectedIndex],

          style: TextStyle(
            color: fbDarkPrimary,

            fontSize: 22.sp,

            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: _screens[_selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,

        backgroundColor: colorScheme.surface,

        selectedItemColor: fbSecondary,

        unselectedItemColor: fbPrimary.withValues(alpha: 0.65),

        showSelectedLabels: false,

        showUnselectedLabels: false,

        currentIndex: _selectedIndex,

        onTap: _onItemTapped,

        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),

          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),

            label: 'Notifications',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person),

            label: 'Lance R. Caasi',
          ),
        ],
      ),
    );
  }
}
