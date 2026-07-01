import 'package:flutter/material.dart';

class AchievementsPanel extends StatelessWidget {
  const AchievementsPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Achievements',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            GestureDetector(
              onTap: () {},
              child: const Row(
                children: [
                  Text(
                    'ดูทั้งหมด',
                    style: TextStyle(
                      fontSize: 12,
                      color: Color(0xFF81B683),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Icon(
                    Icons.chevron_right,
                    color: Color(0xFF81B683),
                    size: 16,
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        // Achievements Badges Row
        Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey[200]!, width: 1),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildAchievementBadge(
                label: 'Eco Starter',
                icon: Icons.spa,
                iconColor: const Color(0xFF81B683),
                badgeColor: const Color(0xFFFFB370),
                isLocked: false,
              ),
              _buildAchievementBadge(
                label: 'Green Shopper',
                icon: Icons.shopping_bag,
                iconColor: const Color(0xFF81B683),
                badgeColor: const Color(0xFFFFB370),
                isLocked: false,
              ),
              _buildAchievementBadge(
                label: 'Eco Explorer',
                icon: Icons.location_on,
                iconColor: const Color(0xFF81B683),
                badgeColor: const Color(0xFF8AC5BA),
                isLocked: false,
              ),
              _buildAchievementBadge(
                label: 'No Plastic',
                icon: Icons.card_giftcard,
                iconColor: const Color(0xFF81B683),
                badgeColor: const Color(0xFFFFD56B),
                isLocked: false,
              ),
              _buildAchievementBadge(
                label: 'Eco Hero',
                icon: Icons.lock,
                iconColor: Colors.grey[400]!,
                badgeColor: Colors.grey[300]!,
                isLocked: true,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAchievementBadge({
    required String label,
    required IconData icon,
    required Color iconColor,
    required Color badgeColor,
    required bool isLocked,
  }) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            // Outer Scalloped Medal Design
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isLocked
                    ? Colors.grey[100]
                    : badgeColor.withValues(alpha: 0.15),
                border: Border.all(
                  color: isLocked ? Colors.grey[300]! : badgeColor,
                  width: 2,
                ),
              ),
            ),
            // Inner Circle
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isLocked
                      ? Colors.grey[200]!
                      : badgeColor.withValues(alpha: 0.4),
                  width: 1,
                ),
              ),
            ),
            // Central Icon
            Icon(
              icon,
              color: isLocked ? Colors.grey[400] : iconColor,
              size: 20,
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: TextStyle(
            fontSize: 9.5,
            fontWeight: FontWeight.bold,
            color: isLocked ? Colors.grey[500] : Colors.black87,
          ),
        ),
      ],
    );
  }
}
