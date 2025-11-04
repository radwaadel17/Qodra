import 'package:qodraapp/core/utlis/appImages.dart';

class NavBarEntity {
  final String title;
  final String activeIcon;
  final String inactiveIcon;
  NavBarEntity(
      {required this.title,
      required this.activeIcon,
      required this.inactiveIcon});
}

List<NavBarEntity> nevBarItems = [
  NavBarEntity(
      title: '',
      activeIcon: Assets.imagesHomeActive,
      inactiveIcon: Assets.imagesHomeInactive),
  NavBarEntity(
      title: '',
      activeIcon: Assets.imagesNotificationsActive,
      inactiveIcon: Assets.imagesNotificationsInactive),
  NavBarEntity(
      title: '',
      activeIcon: Assets.imagesSettingsActive,
      inactiveIcon: Assets.imagesSettingsInactive),
  NavBarEntity(
      title: '',
      activeIcon: Assets.imagesChatActive,
      inactiveIcon: Assets.imagesChatInactive),
];
