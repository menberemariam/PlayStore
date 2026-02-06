import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MostLargeGames extends StatelessWidget {
  const MostLargeGames({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 280, // Increased slightly for better spacing
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: 5, // Changed from 1 to show multiple cards
        itemBuilder: (context, index) {
          return _buildLargestGameCard(index);
        },
      ),
    );
  }

  Widget _buildLargestGameCard(int index) {
    return Container(
      margin: const EdgeInsets.only(right: 16),
      width: 320, // Slightly reduced width for better fit
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 12,),
          // Large game image
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Container(
              height: 180, // Reduced for better proportion
              width: 300, // Takes full width of parent
              color: Colors.grey[850],
              child: Stack(
                fit: StackFit.expand,
                children: [
                  const Icon(
                    Icons.sports_esports,
                    size: 60,
                    color: Colors.greenAccent,
                  ),
                  // Optional: Add image if available
                  // Image.network(
                  //   'your_image_url',
                  //   fit: BoxFit.cover,
                  // ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  width: 64,
                  height: 64,
                  color: Colors.grey[800],
                  child: const Icon(Icons.gamepad, color: Colors.white70),
                ),
              ),
              const SizedBox(width: 12),
              // Texts
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _getDummyTitle(index),
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _getDummySubtitle(index),
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[700],
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.star, size: 16, color: Colors.amber),
                        const SizedBox(width: 4),
                        const Text(
                          '4.4',
                          style: TextStyle(fontSize: 14, color: Colors.black),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          _getDummySize(index),
                          style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _getDummyTitle(int index) {
    final titles = [
      'Football League 2026',
      'Pro League Soccer',
      'Subway Surfers',
      'Asphalt Legends Unite',
      'Call of Duty Mobile',
    ];
    return titles[index % titles.length];
  }

  String _getDummySubtitle(int index) {
    final subs = [
      'Sports • Soccer',
      'Sports • Soccer',
      'Action • Endless runner',
      'Racing',
      'Action • Shooter',
    ];
    return subs[index % subs.length];
  }

  String _getDummySize(int index) {
    final sizes = [
      '169 MB',
      '210 MB',
      '680 MB',
      '1.2 GB',
      '3.1 GB',
    ];
    return sizes[index % sizes.length];
  }
}