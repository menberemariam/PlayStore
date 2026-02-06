import 'package:flutter/material.dart';
import 'package:play_store_ui/core/widgets/reusable_widgets/game_cards.dart';
import 'package:play_store_ui/core/widgets/reusable_widgets/most_large_games.dart';

import '../reusable_widgets/small_game_cards.dart';

class GameForYou extends StatelessWidget {
  const GameForYou({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: _buildRecommendedSection(0),
          ),
          SliverToBoxAdapter(
            child: _largeGameCards(),
          ),

          SliverToBoxAdapter(
            child: _buildSponsoredSection(),
          ),
          SliverToBoxAdapter(
            child: _buildRecommendedSection(0),
          ),
          SliverToBoxAdapter(
            child: GameCards()
            ,
          ),
        ],
      ),
    );
  }

  Widget _buildRecommendedSection(int index) {
    return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header row
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 3, 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(_mainTitle(index),
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.arrow_forward_rounded,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ]
    );
  }

  Widget _largeGameCards() {
    // Horizontal scrollable cards
    return SizedBox(
      height: 260,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: 10,
        itemBuilder: (context, index) {
          return _buildLargeGameCard(index);
        },
      ),
    );
  }

  Widget _buildLargeGameCard(int index) {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: SizedBox(
        width: 280,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Container(
                height: 160,
                width: 280,
                color: Colors.grey[850],
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    const Icon(
                      Icons.sports_esports,
                      size: 60,
                      color: Colors.greenAccent,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            // Game info row
            Row(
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
  // Widget _smallGameCards() {
  //   return SizedBox(
  //     height: 100,
  //     child: ListView.builder(
  //       scrollDirection: Axis.horizontal,
  //       itemCount: 3,
  //       itemBuilder: (context, index) {
  //         return SmallGameCard(
  //           title: _getDummyTitle(index % 10),
  //           subtitle: _getDummySubtitle(index % 10),
  //           size: _getDummySize(index % 10),
  //           width: 300,
  //         );
  //       },
  //     ),
  //   );
  // }
  Widget _buildSponsoredSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header for sponsored section
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 3, 0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Sponsored',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              IconButton(
                onPressed: () {
                  // → Navigate to sponsored section
                },
                icon: const Icon(
                  Icons.arrow_forward_rounded,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
        // Horizontal scrollable sponsored items
        SizedBox(
          height: 160,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: 5,
            itemBuilder: (context, index) {
              return _buildSponsoredCard(index);
            },
          ),
        ),
        const SizedBox(height: 10),
      ],
    );
  }

  Widget _buildSponsoredCard(int index) {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: SizedBox(
        width: 120,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Container(
                height: 100,
                width: 100,
                color: Colors.orange[300],
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    const Icon(
                      Icons.games,
                      size: 30,
                      color: Colors.white,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _getSponsoredTitle(index),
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
                        _ratingSponsored(index),
                        style: const TextStyle(
                          fontSize: 13,
                          color: Colors.black,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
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

  String _mainTitle(int index) {
    final titles = [
      'Recommended for you',
      'Offline games',
      'Discover your next game',
      'Sport games'
    ];
    return titles[index % titles.length];
  }

  String _getDummyTitle(int index) {
    final titles = [
      'Football League 2026',
      'Pro League Soccer',
      'Subway Surfers',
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
    final sizes = [
      '169 MB',
      '210 MB',
      '680 MB',
      '1.2 GB',
      '3.1 GB',
      '980 MB',
      '145 MB',
      '210 MB',
      '98 MB',
      '165 MB'
    ];
    return sizes[index % sizes.length];
  }

  String _getSponsoredTitle(int index) {
    final titles = [
      'Asphalt Legends Unite',
      'Fitness Tracker Plus',
      'Asphalt Legends Unite',
      'Music Streaming Premium',
      'Language Learning App',
    ];
    return titles[index % titles.length];
  }

  String _ratingSponsored(int index) {
    final rates = ['4.0', '4.5', '4.5', '4.5', '4.6'];
    return rates[index % rates.length];
  }
}