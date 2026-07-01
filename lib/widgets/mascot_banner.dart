import 'package:flutter/material.dart';

class MascotBanner extends StatelessWidget {
  const MascotBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFEAF5EA), // Light green background
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          // Mascot icon
          _buildMascotWidget(),
          const SizedBox(width: 12),
          // Speech Bubble
          Expanded(
            child: _buildSpeechBubble(
              'ยอดเยี่ยมมาก! คุณกำลังช่วยโลกไปพร้อมกับสร้างสิ่งดีๆ ให้ตัวเอง',
            ),
          ),
        ],
      ),
    );
  }

  // Cute Vector Mascot in Flutter
  Widget _buildMascotWidget() {
    return SizedBox(
      width: 60,
      height: 75,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Feet
          Positioned(
            bottom: 2,
            left: 14,
            child: Container(
              width: 10,
              height: 6,
              decoration: BoxDecoration(
                color: Colors.green[100],
                borderRadius: BorderRadius.circular(3),
                border: Border.all(color: const Color(0xFF81B683), width: 1.5),
              ),
            ),
          ),
          Positioned(
            bottom: 2,
            right: 14,
            child: Container(
              width: 10,
              height: 6,
              decoration: BoxDecoration(
                color: Colors.green[100],
                borderRadius: BorderRadius.circular(3),
                border: Border.all(color: const Color(0xFF81B683), width: 1.5),
              ),
            ),
          ),
          // Body (bin shape)
          Positioned(
            bottom: 6,
            child: Container(
              width: 44,
              height: 54,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                  bottomLeft: Radius.circular(8),
                  bottomRight: Radius.circular(8),
                ),
                border: Border.all(color: const Color(0xFF81B683), width: 1.5),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Eyes
                  Positioned(
                    top: 14,
                    left: 10,
                    child: Container(
                      width: 5,
                      height: 5,
                      decoration: const BoxDecoration(
                        color: Colors.black,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 14,
                    right: 10,
                    child: Container(
                      width: 5,
                      height: 5,
                      decoration: const BoxDecoration(
                        color: Colors.black,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  // Pink Cheeks
                  Positioned(
                    top: 16,
                    left: 6,
                    child: Container(
                      width: 4,
                      height: 2,
                      decoration: BoxDecoration(
                        color: Colors.pink[100],
                        borderRadius: BorderRadius.circular(1),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 16,
                    right: 6,
                    child: Container(
                      width: 4,
                      height: 2,
                      decoration: BoxDecoration(
                        color: Colors.pink[100],
                        borderRadius: BorderRadius.circular(1),
                      ),
                    ),
                  ),
                  // Smile
                  Positioned(
                    top: 16,
                    child: Container(
                      width: 6,
                      height: 3,
                      decoration: const BoxDecoration(
                        border: Border(
                          bottom: BorderSide(color: Colors.black, width: 1.2),
                        ),
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(3),
                          bottomRight: Radius.circular(3),
                        ),
                      ),
                    ),
                  ),
                  // Recycling logo on chest
                  Positioned(
                    bottom: 6,
                    child: Icon(
                      Icons.recycling,
                      color: const Color(0xFF81B683),
                      size: 16,
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Leaves on head
          Positioned(
            top: 2,
            child: Row(
              children: [
                Transform.rotate(
                  angle: -0.2,
                  child: const Icon(
                    Icons.eco,
                    color: Color(0xFF81B683),
                    size: 12,
                  ),
                ),
                Transform.rotate(
                  angle: 0.2,
                  child: const Icon(
                    Icons.eco,
                    color: Color(0xFF81B683),
                    size: 12,
                  ),
                ),
              ],
            ),
          ),
          // Arms
          Positioned(
            left: 2,
            top: 26,
            child: Container(
              width: 6,
              height: 14,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(3),
                border: Border.all(color: const Color(0xFF81B683), width: 1.5),
              ),
            ),
          ),
          Positioned(
            right: 2,
            top: 26,
            child: Container(
              width: 6,
              height: 14,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(3),
                border: Border.all(color: const Color(0xFF81B683), width: 1.5),
              ),
            ),
          ),
          // Faint background leaf watermark
          Positioned(
            right: -25,
            top: 15,
            child: Opacity(
              opacity: 0.05,
              child: Transform.rotate(
                angle: 0.5,
                child: const Icon(
                  Icons.eco,
                  color: Color(0xFF81B683),
                  size: 60,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Speech bubble UI helper
  Widget _buildSpeechBubble(String text) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.green[100]!, width: 1),
          ),
          child: Text(
            text,
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 11.5,
              fontWeight: FontWeight.w500,
              height: 1.4,
            ),
          ),
        ),
        // speech bubble triangle
        Positioned(
          left: -5,
          top: 20,
          child: Transform.rotate(
            angle: 0.785, // 45 deg
            child: Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(
                  left: BorderSide(color: Colors.green[100]!, width: 1),
                  bottom: BorderSide(color: Colors.green[100]!, width: 1),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
