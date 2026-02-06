import 'package:flutter/material.dart';

class QuoteCard extends StatelessWidget {
  final String quote;

  const QuoteCard({super.key, required this.quote});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 28,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),

        /// ⭐ GRADIENT
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xffDFF6FF),
            Color(0xffE6FFF1),
          ],
        ),

        /// ⭐ SHADOW
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),

      child: Stack(
        children: [

          /// ⭐ katta qo‘shtirnoq
          Positioned(
            right: 0,
            top: -6,
            child: Text(
              "”",
              style: TextStyle(
                fontSize: 90,
                color: Colors.grey.withOpacity(0.25),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Column(
            children: [

              /// ⭐ quote text
              Text(
                quote,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  height: 1.4,
                ),
              ),

              const SizedBox(height: 10),

              /// ⭐ subtitle
              const Text(
                "KUNLIK MOTIVATSIYA",
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.4,
                  color: Colors.green,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
