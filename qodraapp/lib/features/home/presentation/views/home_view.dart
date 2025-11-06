import 'package:flutter/material.dart';
import 'package:qodraapp/core/widgets/custom_nav_bar.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/home_view_body.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final List<Widget> screenPage = const [
    HomeViewBody()
  ]; // settings / notifications / chatbot
  int isSelected = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screenPage[isSelected],
      bottomNavigationBar: CustomNavBar(
        changePage: (idx) {
          isSelected = idx;
          setState(() {});
        },
      ),
    );
  }
}





