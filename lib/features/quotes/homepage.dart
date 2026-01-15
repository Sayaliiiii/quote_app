import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quote_project/features/profile_section/ui/profile_screen.dart';
import 'package:quote_project/features/quotes/qoute_bloc/quote_bloc.dart';
import 'package:quote_project/features/quotes/qoute_bloc/quote_event.dart';
import 'package:quote_project/features/quotes/ui/quote_feed.dart';

import '../../core/constant.dart' show AppColors;
import '../favourites/ui/favourite_screen.dart';
import '../my_collection/ui/my_collection_scren.dart';

class HomePage extends StatefulWidget {
  static final ValueNotifier<int> tabController = ValueNotifier(0);

  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final screens = [
     QuoteFeed(),
    const MyCollectionScreen(),
    FavouriteScreen(),
    const ProfileScreen(),
  ];

  final titles = const [
    "Quotes",
    "Collections",
    "Favourites",
    "Profile",
  ];



  @override
  void initState() {
    super.initState();
    context.read<QuoteBloc>().add(LoadQuotes());
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: HomePage.tabController,
      builder: (context, index, _) {
        return Scaffold(
          backgroundColor: AppColors.bg,
          extendBody: true,

          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            title: Text(
              titles[index],
              style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            centerTitle: true,
          ),

          body: screens[index],

          bottomNavigationBar: Container(
            margin: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.card.withOpacity(0.9),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Colors.white.withOpacity(0.05)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.5),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: BottomNavigationBar(
              type: BottomNavigationBarType.fixed,
              currentIndex: index,
              onTap: (i) => HomePage.tabController.value = i,
              backgroundColor: Colors.transparent,
              elevation: 0,

              selectedItemColor: AppColors.primary,
              unselectedItemColor: Colors.white70,

              selectedLabelStyle: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
              unselectedLabelStyle: const TextStyle(
                fontWeight: FontWeight.w500,
              ),

              showSelectedLabels: true,
              showUnselectedLabels: true,

              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.format_quote),
                  label: "Quotes",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.collections),
                  label: "Collections",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.favorite),
                  label: "Favourites",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.person),
                  label: "Profile",
                ),
              ],
            )

          ),
        );
      },
    );
  }

}
