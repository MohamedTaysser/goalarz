import 'package:flutter/material.dart';
import 'package:goalarz/features/user/communityy/community/presentation/views/community_screen.dart';
import 'package:goalarz/features/custom_widgets/custom_menu_button.dart';
import 'package:goalarz/features/user/notification/notification_screen.dart';
import '../../custom_widgets/custom_drawer.dart';
import '../fields/fields_screen.dart';
import '../market_place/market_place_screen.dart';
import '../reservations/reservations_screen.dart';
import '../search/search_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  final int initialIndex;

  const MainNavigationScreen({super.key, this.initialIndex = 2});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  late int _selectedIndex;

  final List<Widget> _screens = [
    CommunityScreen(),
    const ReservationsScreen(),
    const FieldsScreen(),
    const NotificationsScreen(),
    const MarketPlaceScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],

      drawer: DrawerWidget(),

      appBar: AppBar(
        backgroundColor: const Color(0xfffafafa),
        leading: CustomMenuButton(),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SearchScreen()),
              );
            },
            icon: const Icon(Icons.search, size: 30, color: Color(0xff03BC3E)),
          ),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xff07F26D),
        unselectedItemColor: Colors.grey.shade500,
        showUnselectedLabels: true,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.people_alt_outlined),
            label: 'Communities',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.watch_later_outlined),
            label: 'Reservations',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.sports_soccer),
            label: 'Fields',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_none),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.storefront_outlined),
            label: 'Marketplace',
          ),
        ],
      ),
    );
  }
}
