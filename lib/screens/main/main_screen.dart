import 'dart:ui' show ImageFilter;
import 'package:flutter/material.dart';
import '../../app_colors.dart';
import '../../services/storage_service.dart';
import '../auth/account_prompt.dart';
import 'home_screen.dart';
import 'saved_screen.dart';
import 'watch_history_screen.dart';
import 'downloads_screen.dart';
import 'profile_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final GlobalKey<SavedScreenState> _savedKey = GlobalKey<SavedScreenState>();

  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    // Signing in or up resets the app to a fresh MainScreen, so the guest
    // check only needs to happen once here.
    _screens = StorageService.loggedIn.value
        ? [
            const HomeScreen(),
            SavedScreen(key: _savedKey),
            const WatchHistoryScreen(),
            const DownloadsScreen(),
            const ProfileScreen(),
          ]
        : const [
            HomeScreen(),
            GuestPlaceholder(
              icon: Icons.bookmark_rounded,
              title: 'Save movies for later',
              message: 'Sign up to build your list of movies to watch next.',
            ),
            GuestPlaceholder(
              icon: Icons.play_circle_fill_rounded,
              title: 'Pick up where you left off',
              message: 'Sign up to keep track of what you watch.',
            ),
            GuestPlaceholder(
              icon: Icons.download_rounded,
              title: 'Watch offline',
              message: 'Sign up to download movies and watch them anywhere.',
            ),
            GuestPlaceholder(
              icon: Icons.person_rounded,
              title: 'Your FaithDuke account',
              message:
                  'Sign up or sign in to manage your profile and subscription.',
              showLegalLinks: true,
            ),
          ];
  }

  final List<Map<String, dynamic>> _navItems = [
    {
      "icon": Icons.home_rounded,
      "label": "Home",
    },
    {
      "icon": Icons.bookmark_rounded,
      "label": "Saved",
    },
    {
      "icon": Icons.play_circle_fill_rounded,
      "label": "History",
    },
    {
      "icon": Icons.download_rounded,
      "label": "Downloads",
    },
    {
      "icon": Icons.person_rounded,
      "label": "Profile",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,

      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(14, 0, 14, 18),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(22),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 26, sigmaY: 26),
            child: Container(
              height: 68,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              decoration: BoxDecoration(
                color: AppColors.darkBg.withAlpha(210),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: AppColors.primary.withValues(alpha: 0.18),
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.35),
                    blurRadius: 24,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(
                  _navItems.length,
                  (index) {
                    final isSelected = _currentIndex == index;

                    return GestureDetector(
                      onTap: () {
                        setState(() => _currentIndex = index);
                        if (index == 1) _savedKey.currentState?.refresh();
                      },
                      behavior: HitTestBehavior.opaque,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Top accent bar for the active tab.
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 260),
                            curve: Curves.easeOut,
                            height: 3,
                            width: isSelected ? 22 : 0,
                            margin: const EdgeInsets.only(bottom: 7),
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 280),
                            curve: Curves.easeInOut,
                            padding: EdgeInsets.symmetric(
                              horizontal: isSelected ? 13 : 9,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColors.primary
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  _navItems[index]["icon"],
                                  color: isSelected
                                      ? Colors.black
                                      : Colors.white38,
                                  size: 22,
                                ),
                                if (isSelected) ...[
                                  const SizedBox(width: 7),
                                  Text(
                                    _navItems[index]["label"],
                                    style: const TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 12.5,
                                      letterSpacing: 0.2,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}