import 'package:flutter/material.dart';
import 'package:goalarz/features/user/search/history_screen.dart';
import 'package:goalarz/features/user/search/searching_screen.dart';
import 'package:goalarz/features/user/search/widgets/custom_card_search.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfffafafa),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.arrow_back_ios),
                  ),
                  Expanded(
                    child: TextFormField(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context) => SearchingScreen(),));
                      },
                      onFieldSubmitted: (val){
                        Navigator.push(context, MaterialPageRoute(builder: (context) => SearchingScreen(),));
                      },
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.search, color: Colors.grey),
                        hintText: "Search Field",
                        hintStyle: TextStyle(color: Colors.grey),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: Colors.grey[400]!),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: Colors.grey[400]!),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Divider(color: Colors.white24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Recent Searches",
                    style: TextStyle(fontWeight: FontWeight.w400, fontSize: 14),
                  ),
                  IconButton(onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => HistoryScreen(),));
                  }, icon: Icon(Icons.menu)),
                ],
              ),
              Expanded(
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
              // CustomCardSearch(
              //   imgPath: 'assets/images/elnasr.png',
              //   club: 'El Nasr Sporting Club',
              //   location: '5 Al-Montazah Road, Smouha District',
              //   icon: Icon(Icons.delete),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
