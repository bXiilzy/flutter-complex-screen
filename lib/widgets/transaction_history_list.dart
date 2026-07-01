import 'package:flutter/material.dart';

class TransactionHistoryList extends StatelessWidget {
  const TransactionHistoryList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'ประวัติการทำรายการ',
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
        // Transaction List
        _buildTransactionItem(
          icon: Icons.qr_code_scanner,
          iconColor: const Color(0xFF81B683),
          iconBgColor: const Color(0xFFEAF5EA),
          title: 'สแกน QR code ที่ร้านกระเจี๊ยบ',
          date: '02/09/2568',
          time: '14:32',
          place: 'Cha-ji Coffee',
          points: '+10 XP',
          isPositive: true,
        ),
        _buildTransactionItem(
          icon: Icons.qr_code_scanner,
          iconColor: const Color(0xFF81B683),
          iconBgColor: const Color(0xFFEAF5EA),
          title: 'สแกน QR code ที่ร้านลูกชิ้นอ้วน',
          date: '01/09/2568',
          time: '10:18',
          place: 'ร้านลูกชิ้นอ้วน',
          points: '+5 XP',
          isPositive: true,
        ),
        _buildTransactionItem(
          icon: Icons.card_giftcard,
          iconColor: const Color(0xFFE89090),
          iconBgColor: const Color(0xFFFFEBEE),
          title: 'แลกกระบอกน้ำตราหมี',
          date: '03/08/2568',
          time: '17:45',
          place: 'GreenPoint Shop',
          points: '-50 XP',
          isPositive: false,
        ),
        _buildTransactionItem(
          icon: Icons.star_outline,
          iconColor: const Color(0xFF81B683),
          iconBgColor: const Color(0xFFEAF5EA),
          title: 'โบนัสกิจกรรม แต้ม x2',
          date: '28/07/2568',
          time: '09:20',
          place: 'งาน Green Life',
          points: '+20 XP',
          isPositive: true,
        ),
      ],
    );
  }

  Widget _buildTransactionItem({
    required IconData icon,
    required Color iconColor,
    required Color iconBgColor,
    required String title,
    required String date,
    required String time,
    required String place,
    required String points,
    required bool isPositive,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.grey[150] ?? const Color(0xFFF0F2F0),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          // Icon Box
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: iconBgColor,
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: 18,
            ),
          ),
          const SizedBox(width: 12),
          // Title / Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '$date  •  $time  •  $place',
                  style: TextStyle(
                    fontSize: 10.5,
                    color: Colors.grey[500],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          // Points
          Text(
            points,
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.bold,
              color: isPositive ? const Color(0xFF81B683) : const Color(0xFFE89090),
            ),
          ),
          const SizedBox(width: 4),
          Icon(
            Icons.chevron_right,
            color: Colors.grey[400],
            size: 18,
          ),
        ],
      ),
    );
  }
}
