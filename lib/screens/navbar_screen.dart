// ignore_for_file: deprecated_member_use

import 'package:deteksi_banjir/screens/kontak_darurat.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:deteksi_banjir/screens/chat_screen.dart';
import 'package:deteksi_banjir/screens/flood_screen.dart';
import 'package:deteksi_banjir/screens/news_screen.dart';
import 'package:deteksi_banjir/screens/weather_screen.dart';

class NavbarScreen extends StatefulWidget {
  const NavbarScreen({super.key});

  @override
  State<NavbarScreen> createState() => _NavbarScreenState();
}

class _NavbarScreenState extends State<NavbarScreen> 
    with TickerProviderStateMixin {
  int _selectedIndex = 0;
  late PageController _pageController;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  static final List<Widget> _pages = <Widget>[
    const FloodScreen(),
    const WeatherApp(),
    const NewsScreen(),
    const ChatScreen(),
    const KontakDarurat(),
  ];

  final List<NavItem> _navItems = [
    NavItem(
      icon: Icons.water_drop_outlined,
      selectedIcon: Icons.water_drop,
      label: 'Flood',
    ),
    NavItem(
      icon: Icons.wb_sunny_outlined,
      selectedIcon: Icons.wb_sunny,
      label: 'Weather',
    ),
    NavItem(
      icon: Icons.newspaper_outlined,
      selectedIcon: Icons.newspaper,
      label: 'News',
    ),
    NavItem(
      icon: Icons.forum_outlined,
      selectedIcon: Icons.forum,
      label: 'Chat',
    ),
    NavItem(
      icon: Icons.emergency_outlined,
      selectedIcon: Icons.emergency,
      label: 'Emergency',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
    _animationController.forward();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _onDestinationSelected(int index) {
    if (_selectedIndex != index) {
      
      HapticFeedback.lightImpact();
      
      setState(() {
        _selectedIndex = index;
      });
      
      _pageController.animateToPage(
        index,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: PageView(
          controller: _pageController,
          onPageChanged: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
          children: _pages,
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _onDestinationSelected,
        destinations: _navItems.map((item) {
          return NavigationDestination(
            icon: Icon(item.icon),
            selectedIcon: Icon(item.selectedIcon),
            label: item.label,
          );
        }).toList(),
      ),
    );
  }
}

class NavItem {
  final IconData icon;
  final IconData selectedIcon;
  final String label;

  const NavItem({
    required this.icon,
    required this.selectedIcon,
    required this.label,
  });
}