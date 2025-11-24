import 'package:flutter/material.dart';
import 'package:goalarz/features/owner/fields/earn_tab.dart';
import 'package:goalarz/features/owner/fields/field_tab.dart';


class BookPlaygroundScreen extends StatefulWidget {
  const BookPlaygroundScreen({super.key});

  @override
  State<BookPlaygroundScreen> createState() => _BookPlaygroundScreenState();
}

class _BookPlaygroundScreenState extends State<BookPlaygroundScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int? selectedSlot;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFAFAFA),
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back_ios, size: 28),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(130),
          child: Container(
            color: const Color(0xFFFAFAFA),
            child: Column(
              children: [
                const SizedBox(height: 10),
                const Text(
                  "El Nasr Sporting Club",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 6),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.location_on_outlined,
                        color: Colors.grey, size: 18),
                    SizedBox(width: 4),
                    Text(
                      "5 Al-Montazah Road, Smouha District",
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Divider(height: 1, color: Color(0xFFE0E0E0)),
                TabBar(
                  controller: _tabController,
                  indicatorColor: const Color(0xff03BC3E),
                  indicatorWeight: 3.5,
                  labelColor: Colors.black,
                  unselectedLabelColor: const Color(0xFFABABAB),
                  labelStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                  unselectedLabelStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                  tabs: const [
                    Tab(text: "Field"),
                    Tab(text: "Earnings"),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [FieldTab(), EarnTab()],
      ),
    );
  }




}


