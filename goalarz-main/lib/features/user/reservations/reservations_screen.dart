import 'package:flutter/material.dart';
import 'package:goalarz/features/user/reservations/f_screen1.dart';
import 'package:goalarz/features/user/reservations/r_screen1.dart';


class ReservationsScreen extends StatefulWidget {
  const ReservationsScreen({super.key});

  @override
  State<ReservationsScreen> createState() => _ReservationsScreenState();
}

class _ReservationsScreenState extends State<ReservationsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this, initialIndex: 0); // Flash Player selected by default
    _tabController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: 81,
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(
                  top: BorderSide(color: Color(0x40121212), width: 0.5),
                  bottom: BorderSide(color: Color(0x40121212), width: 0.5),
                ),
              ),
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildTab("Reservations", 0),
                    Container(
                      width: 1,
                      height: 25,
                      color: const Color.fromRGBO(18, 18, 18, 0.25),
                      margin: const EdgeInsets.symmetric(horizontal: 12),
                    ),
                    _buildTab("Flash Player", 1),
                  ],
                ),
              ),
            ),

            // 🟢 TabBarView
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: const [
                  RScreen1(),
                  FScreen1(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTab(String title, int index) {
    bool isSelected = _tabController.index == index;
    return GestureDetector(
      onTap: () {
        _tabController.animateTo(index);
      },
      child: Text(
        title,
        style: TextStyle(
          fontFamily: 'Delight',
          fontSize: 18,
          fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
          color: isSelected
              ? Colors.black
              : const Color.fromRGBO(18, 18, 18, 0.25),
        ),
      ),
    );
  }
}
