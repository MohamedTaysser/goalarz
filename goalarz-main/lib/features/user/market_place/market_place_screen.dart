import 'package:flutter/material.dart';
import 'package:goalarz/features/user/market_place/reservations.dart';
import 'flash_player.dart';

class MarketPlaceScreen extends StatefulWidget {
  const MarketPlaceScreen({super.key});

  @override
  State<MarketPlaceScreen> createState() => _MarketPlaceScreenState();
}

class _MarketPlaceScreenState extends State<MarketPlaceScreen>
    with TickerProviderStateMixin {
  String? selectedClub;
  int selectedField = 1;

  final List<String> clubs = [
    "El Nasr Sporting Club1",
    "El Nasr Sporting Club2",
  ];

  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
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
    final size = MediaQuery.of(context).size;

    double padding = size.width * 0.04;
    double fontSmall = (size.width * 0.035).clamp(12, 15);
    double fontMedium = (size.width * 0.04).clamp(14, 17);
    double fontLarge = (size.width * 0.05).clamp(16, 20);

    return Scaffold(
      backgroundColor: const Color(0xffFAFAFA),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Column(
              children: [
                SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.all(padding),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Type Filters
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            Text("Type: ",
                                style: TextStyle(
                                    fontSize: fontMedium,
                                    fontWeight: FontWeight.w600)),
                            _buildTypeChip(
                                "5 vs 5", selectedField == 1, () => _selectField(1)),
                            _buildTypeChip(
                                "7 vs 7", selectedField == 2, () => _selectField(2)),
                            _buildTypeChip(
                                "11 vs 11", selectedField == 3, () => _selectField(3)),
                          ],
                        ),
                        SizedBox(height: constraints.maxHeight * 0.02),

                        // Facility Dropdown
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text("Facility:",
                                style: TextStyle(
                                    fontSize: fontMedium,
                                    fontWeight: FontWeight.w600)),
                            SizedBox(width: size.width * 0.03),
                            Expanded(
                              child: Container(
                                padding:
                                const EdgeInsets.symmetric(horizontal: 12),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                      color: const Color(0xff03BC3E), width: 1.5),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.15),
                                      spreadRadius: 1,
                                      blurRadius: 3,
                                      offset: const Offset(0, 1),
                                    ),
                                  ],
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    value: selectedClub,
                                    hint: Text(
                                      "Select Facility Club",
                                      style: TextStyle(
                                          color: Colors.grey, fontSize: fontSmall),
                                    ),
                                    isExpanded: true,
                                    icon: const Icon(Icons.keyboard_arrow_down,
                                        color: Color(0xff03BC3E)),
                                    dropdownColor: Colors.white,
                                    borderRadius: BorderRadius.circular(12),
                                    items: clubs.map((club) {
                                      return DropdownMenuItem(
                                        value: club,
                                        child: Row(
                                          children: [
                                            const Icon(Icons.location_city,
                                                color: Color(0xff03BC3E)),
                                            const SizedBox(width: 10),
                                            Text(
                                              club,
                                              style:
                                              TextStyle(fontSize: fontSmall),
                                            ),
                                          ],
                                        ),
                                      );
                                    }).toList(),
                                    onChanged: (value) {
                                      setState(() {
                                        selectedClub = value;
                                      });
                                    },
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // =======================
                // 🔹 TAB BAR
                // =======================
                Container(
                  color: Colors.white,
                  child: TabBar(
                    controller: _tabController,
                    indicatorColor: const Color(0xff03BC3E),
                    labelColor: Colors.black,
                    unselectedLabelColor: Colors.grey,
                    labelStyle: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: fontMedium,
                    ),
                    tabs: [
                      _buildTab("Reservations", 0),
                      _buildTab("Flash Player", 1),
                    ],
                  ),
                ),

                // =======================
                // 🔹 TAB VIEWS
                // =======================
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    children: const [
                      Reservations(),
                      FlashPlayer(),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  // ==========================
  // 🔸 Helper Widgets
  // ==========================

  void _selectField(int field) {
    setState(() {
      selectedField = field;
    });
  }

  Widget _buildTypeChip(String label, bool selected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? const Color(0xff03BC3E) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected ? const Color(0xff03BC3E) : Colors.grey.shade300,
          ),
          boxShadow: selected
              ? [
            BoxShadow(
              color: Colors.green.withOpacity(0.15),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ]
              : [],
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : Colors.black87,
            fontWeight: selected ? FontWeight.bold : FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildTab(String title, int index) {
    bool isSelected = _tabController.index == index;
    return Tab(
      child: Text(
        title,
        style: TextStyle(
          fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
          color: isSelected ? Colors.black : Colors.grey,
        ),
      ),
    );
  }
}
