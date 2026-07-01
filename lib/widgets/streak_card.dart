import 'package:flutter/material.dart';

class StreakCard extends StatelessWidget {
  const StreakCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[200]!, width: 1),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Left part: streak texts
          Expanded(
            flex: 4,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    // Fire Icon Circle
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: const BoxDecoration(
                        color: Color(0xFFEAF5EA),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.whatshot,
                        color: Color(0xFF81B683),
                        size: 18,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'ใช้แอปต่อเนื่อง',
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.black54,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Row(
                          textBaseline: TextBaseline.alphabetic,
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          children: [
                            Text(
                              '12',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF81B683),
                              ),
                            ),
                            Text(
                              ' วัน',
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.black87,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  'เก่งมาก! รักษ์โลกอย่างต่อเนื่อง',
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ),
          // Vertical divider
          Container(
            height: 40,
            width: 1,
            color: Colors.grey[200],
          ),
          const SizedBox(width: 8),
          // Right part: Mon-Sun list
          Expanded(
            flex: 6,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStreakDay(dayLabel: 'จ.', isChecked: true),
                _buildStreakDay(dayLabel: 'อ.', isChecked: true),
                _buildStreakDay(dayLabel: 'พ.', isChecked: true),
                _buildStreakDay(dayLabel: 'พฤ.', isChecked: true),
                _buildStreakDay(dayLabel: 'ศ.', isChecked: true),
                _buildStreakDay(dayLabel: 'ส.', isChecked: true),
                _buildStreakDay(dayLabel: 'อา.', isChecked: false),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStreakDay({required String dayLabel, required bool isChecked}) {
    return Column(
      children: [
        Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isChecked ? const Color(0xFF81B683) : Colors.grey[200],
          ),
          child: isChecked
              ? const Icon(Icons.check, color: Colors.white, size: 12)
              : null,
        ),
        const SizedBox(height: 6),
        Text(
          dayLabel,
          style: TextStyle(
            fontSize: 10,
            color: Colors.grey[600],
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
