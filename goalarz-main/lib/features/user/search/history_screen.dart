import 'package:flutter/material.dart';
import 'package:goalarz/features/user/search/widgets/custom_card_search.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("History")),
      body: Padding(
        padding: const EdgeInsets.all(9.0),
        child: ListView.separated(
          itemBuilder: (context, index) => CustomCardSearch(
            imgPath: 'assets/images/elnasr.png',
            club: 'El Nasr Sporting Club',
            location: '5 Al-Montazah Road, Smouha District',
            icon: Icon(Icons.delete), onTap: () {  },
          ),
          separatorBuilder: (context, index) => SizedBox(height: 10,),
          itemCount: 5,
        ),
      ),
    );
  }
}
