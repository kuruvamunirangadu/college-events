import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  final int currentIndex;
  final Function(int) onItemSelected;

  const AppDrawer({
    super.key,
    required this.currentIndex,
    required this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Theme.of(context).colorScheme.primary,
              Theme.of(context).colorScheme.secondary,
            ],
          ),
        ),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(
                color: Colors.transparent,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.white.withOpacity(0.3), width: 2),
                    ),
                    child: const Icon(Icons.school, size: 40, color: Colors.white),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Campus Events',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                          fontSize: 24,
                        ),
                  ),
                  Text(
                    'Portal',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.white.withOpacity(0.8),
                          letterSpacing: 2,
                        ),
                  ),
                ],
              ),
            ),
          _buildDrawerItem(
            context: context,
            icon: Icons.dashboard,
            title: 'Dashboard',
            index: 0,
            isSelected: currentIndex == 0,
          ),
          _buildDrawerItem(
            context: context,
            icon: Icons.event,
            title: 'Events',
            index: 1,
            isSelected: currentIndex == 1,
          ),
          _buildDrawerItem(
            context: context,
            icon: Icons.people,
            title: 'Models',
            index: 2,
            isSelected: currentIndex == 2,
          ),
          _buildDrawerItem(
            context: context,
            icon: Icons.announcement,
            title: 'Announcements',
            index: 3,
            isSelected: currentIndex == 3,
          ),
          _buildDrawerItem(
            context: context,
            icon: Icons.groups,
            title: 'Clubs',
            index: 4,
            isSelected: currentIndex == 4,
          ),
          const SizedBox(height: 8),
          Divider(color: Colors.white.withOpacity(0.3), thickness: 1),
          const SizedBox(height: 8),
          _buildDrawerItem(
            context: context,
            icon: Icons.settings,
            title: 'Settings',
            index: 5,
            isSelected: false,
          ),
          _buildDrawerItem(
            context: context,
            icon: Icons.logout,
            title: 'Logout',
            index: 6,
            isSelected: false,
          ),
        ],
      ),
    ));
  }

  Widget _buildDrawerItem({
    required BuildContext context,
    required IconData icon,
    required String title,
    required int index,
    required bool isSelected,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: isSelected ? Colors.white.withOpacity(0.2) : Colors.transparent,
        border: isSelected ? Border.all(color: Colors.white.withOpacity(0.5), width: 2) : null,
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.white, size: 26),
        title: Text(
          title,
          style: TextStyle(
            color: Colors.white,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            fontSize: 16,
          ),
        ),
        selected: isSelected,
        onTap: () {
          Navigator.pop(context);
          onItemSelected(index);
        },
      ),
    );
  }
}
