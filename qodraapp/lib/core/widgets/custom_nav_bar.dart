import 'package:flutter/material.dart';
import 'package:qodraapp/core/utlis/app_colors.dart';
import 'package:qodraapp/core/utlis/app_shadow.dart';
import 'package:qodraapp/features/home/domain/entities/nav_bar_entity.dart';
import 'package:qodraapp/features/home/presentation/views/widgets/nav%20bar/nav_bar_select.dart';

class CustomNavBar extends StatefulWidget {
  const CustomNavBar({super.key, required this.changePage});
  final void Function(int) changePage;

  @override
  State<CustomNavBar> createState() => _CustomNavBarState();
}

class _CustomNavBarState extends State<CustomNavBar> {
  int isSelected = 0;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
          color: AppColors.white, boxShadow: [AppShadows.dropShadow]),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: getNavBarItems(context).asMap().entries.map((entry) {
          return Expanded(
              child: GestureDetector(
                  onTap: () {
                    isSelected = entry.key;
                    widget.changePage(entry.key);
                    setState(() {});
                  },
                  child: (NavBarSelect(
                    navBarEntity: entry.value,
                    isSelected: isSelected == entry.key,
                  ))));
        }).toList(),
      ),
    );
  }
}
