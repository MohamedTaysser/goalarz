import 'package:flutter/material.dart';
import 'package:goalarz/features/custom_widgets/drawer_owner.dart';
import 'package:goalarz/features/owner/fields/edit_fields.dart';
import 'package:goalarz/features/owner/fields/my_fields_screen.dart';
import 'package:goalarz/features/owner/reservation/reservations_owner_screen.dart';
import 'package:goalarz/features/custom_widgets/custom_menu_button.dart';
import '../../core/app_colors.dart';

class NavigationOwner extends StatefulWidget {
  const NavigationOwner({super.key});

  @override
  State<NavigationOwner> createState() => _NavigationOwnerState();
}

class _NavigationOwnerState extends State<NavigationOwner> {
  int _selectedIndex = 1;
  final List<Widget> _screens = [
    const EditFields(),
    const MyFieldsScreen(),
    const ReservationsOwnerScreen()
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const DrawerOwner(),
      appBar: AppBar(
        leading: const CustomMenuButton(),
        backgroundColor: AppColors.white,
        elevation: 0,
      ),
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.white,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textGrey,
        showUnselectedLabels: true,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.edit),
            label: 'Edit',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.card_giftcard_rounded),
            label: 'My Fields',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.watch_later_outlined),
            label: 'Reservation',
          ),
        ],
      ),
    );
  }
}
