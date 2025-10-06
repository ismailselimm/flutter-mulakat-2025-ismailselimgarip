import 'package:flutter/material.dart';

class ActionButtons extends StatelessWidget {
  const ActionButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 170,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _ActionButton(
            title: 'Receive',
            icon: Icons.call_received,
            color: const Color(0xFF9B6BB4),
            imagePath: 'assets/images/2.png',
          ),
          const SizedBox(width: 16),
          _ActionButton(
            title: 'Send',
            icon: Icons.send,
            color: const Color(0xFF6B5B95),
            imagePath: 'assets/images/1.png',
          ),
          const SizedBox(width: 16),
          _ActionButton(
            title: 'Swap',
            icon: Icons.swap_horiz,
            color: const Color(0xFFB4A0D0),
            imagePath: 'assets/images/3.png',
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final String imagePath;

  const _ActionButton({
    required this.title,
    required this.icon,
    required this.color,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Ana Container (Kare)
        Container(
          width: 160,
          height: 160,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(35),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Icon(
                      Icons.arrow_forward,
                      color: Colors.white,
                      size: 22,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        // Görsel - Sağ üstte taşan
        Positioned(
          top: 0,
          right: -30,
          child: Image.asset(
            imagePath,
            width: 120,
            height: 120,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  size: 50,
                  color: Colors.white.withOpacity(0.9),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
