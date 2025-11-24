import 'package:flutter/material.dart';
import 'package:goalarz/features/user/communityy/community/presentation/widgets/communities_tab.dart';
import 'package:goalarz/features/user/communityy/community/presentation/widgets/flash_player_tab.dart';

class CommunityScreen extends StatefulWidget {
  const CommunityScreen({super.key});

  @override
  State<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends State<CommunityScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int initialTab = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is int) {
      initialTab = args;
    }
    _tabController = TabController(length: 2, vsync: this, initialIndex: initialTab);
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
    // 🔹 أزلنا Scaffold
    return SafeArea(
      child: Column(
        children: [
          // 🟢 Custom Tab Bar with green underline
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
                  _buildTab("Communities", 0),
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
                CommunitiesTab(),
                FlashPlayerTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTab(String title, int index) {
    bool isSelected = _tabController.index == index;
    return GestureDetector(
      onTap: () {
        _tabController.animateTo(index);
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 10),
          Text(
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
          const SizedBox(height: 8),
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeInOut,
            height: 3,
            width: isSelected ? 150 : 0,
            decoration: BoxDecoration(
              color: const Color(0xff03BC3E),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ],
      ),
    );
  }
}
