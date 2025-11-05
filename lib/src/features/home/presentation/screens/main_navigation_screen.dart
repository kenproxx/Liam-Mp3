import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_constants.dart';

class MainNavigationScreen extends StatefulWidget {
  final Widget child;

  const MainNavigationScreen({
    required this.child,
    super.key,
  });

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  final List<NavigationItem> _items = [
    NavigationItem(
      label: AppStrings.home,
      icon: Icons.home_outlined,
      selectedIcon: Icons.home,
      path: '/home',
    ),
    NavigationItem(
      label: AppStrings.search,
      icon: Icons.search_outlined,
      selectedIcon: Icons.search,
      path: '/search',
    ),
    NavigationItem(
      label: AppStrings.library,
      icon: Icons.library_music_outlined,
      selectedIcon: Icons.library_music,
      path: '/library',
    ),
    NavigationItem(
      label: AppStrings.downloads,
      icon: Icons.download_outlined,
      selectedIcon: Icons.download,
      path: '/downloads',
    ),
    NavigationItem(
      label: AppStrings.settings,
      icon: Icons.settings_outlined,
      selectedIcon: Icons.settings,
      path: '/settings',
    ),
  ];

  void _onItemTapped(int index) {
    if (index != _currentIndex) {
      setState(() {
        _currentIndex = index;
      });
      context.go(_items[index].path);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.child,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        items: _items
            .map(
              (item) => BottomNavigationBarItem(
                icon: Icon(item.icon),
                activeIcon: Icon(item.selectedIcon),
                label: item.label,
              ),
            )
            .toList(),
      ),
    );
  }
}

class NavigationItem {
  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final String path;

  NavigationItem({
    required this.label,
    required this.icon,
    required this.selectedIcon,
    required this.path,
  });
}
