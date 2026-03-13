import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MediumWidgets extends StatelessWidget{
  MediumWidgets({super.key});

  Widget build(BuildContext context){
    return Scaffold(
      body: _buildSponsoredSection(),
    );
  }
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
                        ("_getSponsoredTitle(index)"),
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
                        ("_ratingSponsored(index)"),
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

}