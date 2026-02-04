import 'package:flutter/material.dart';

class GamesBody extends StatelessWidget {
  const GamesBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // You probably don't need AppBar here — it's already in HomeScreen
      // If you want local one → keep it, otherwise remove
      body: CustomScrollView(
        slivers: [
          // If you want a pinned header for this screen
          // SliverAppBar(...),

          SliverToBoxAdapter(
            child: _buildRecommendedSection(),
          ),

          // Add more sections later: e.g. Sponsored, Top charts previews, etc.
          SliverToBoxAdapter(
            child: _buildSponsoredBanner(),
          ),

          // More sections...
        ],
      ),
    );
  }

  Widget _buildRecommendedSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header row
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 3, 0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Recommended for you',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              IconButton(
                onPressed: () {
                  // → Navigate to full list screen
                },
                icon: const Icon(
                  Icons.arrow_forward_rounded,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),

        // Horizontal scrollable cards
        SizedBox(
          height: 260, // Adjust based on your card design
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: 10, // dummy — replace with real data length
            itemBuilder: (context, index) {
              return _buildGameCard(index);
            },
          ),
        ),

        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildGameCard(int index) {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: SizedBox(
        width: 280, // typical wide card width in Play Store
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Large preview image / video thumbnail (most important part)
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Container(
                height: 160,
                width: 280,
                color: Colors.grey[850],
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    // In real app → use Image.network or cached_network_image
                    const Icon(
                      Icons.sports_esports,
                      size: 60,
                      color: Colors.greenAccent,
                    ),
                    //
                  ],
                ),
              ),
            ),

            const SizedBox(height: 8),

            // Row: icon + texts
            Row(
              children: [
                // App/Game icon
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    width: 48,
                    height: 48,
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
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,

                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        _getDummySubtitle(index),
                        style: const TextStyle(
                          fontSize: 13,
                          color: Colors.black,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.star, size: 14, color: Colors.amber),
                          const SizedBox(width: 4),
                          const Text(
                            '4.4',
                            style: TextStyle(fontSize: 13, color: Colors.black),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            _getDummySize(index),
                            style: const TextStyle(fontSize: 13, color: Colors.black),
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
      ),
    );
  }

  // Dummy data helpers — replace with your real model
  String _getDummyTitle(int index) {
    final titles = [
      'Football League 2026',
      'Dream League Soccer',
      'PUBG MOBILE',
      'Asphalt Legends Unite',
      'Call of Duty Mobile',
      'Genshin Impact',
      'Among Us',
      'Roblox',
      'Candy Crush Saga',
      'Subway Surfers',
    ];
    return titles[index % titles.length];
  }

  String _getDummySubtitle(int index) {
    final subs = [
      'Sports • Soccer',
      'Sports • Soccer',
      'Action • Tactical shooter',
      'Racing',
      'Action',
      'RPG • Open world',
      'Social deduction',
      'Adventure • Multiplayer',
      'Puzzle • Casual',
      'Arcade • Endless runner',
    ];
    return subs[index % subs.length];
  }

  String _getDummySize(int index) {
    final sizes = ['169 MB', '210 MB', '680 MB', '1.2 GB', '3.1 GB', '980 MB', '145 MB', '210 MB', '98 MB', '165 MB'];
    return sizes[index % sizes.length];
  }

  Widget _buildSponsoredBanner() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Sponsored • Suggested for you',
            style: TextStyle(
              fontSize: 14,
              color: Colors.black,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Container(
              height: 140,
              color: Colors.deepPurple[900],
              child: Stack(
                children: [
                  // Placeholder for banner image
                  const Center(
                    child: Icon(Icons.gamepad_outlined, size: 80, color: Colors.white24),
                  ),
                  Positioned(
                    bottom: 12,
                    left: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.greenAccent[700],
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'Install',
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}