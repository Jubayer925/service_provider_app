import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class BiddingScreenShimmer extends StatelessWidget {
  const BiddingScreenShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Column(
        children: [
          /// 🔹 Top Summary Cards
          Row(
            children: [
              Expanded(child: _summaryCard()),
              const SizedBox(width: 12),
              Expanded(child: _summaryCard()),
            ],
          ),

          const SizedBox(height: 20),

          /// 🔹 List Shimmer
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 5,
            itemBuilder: (_, __) => _listItem(),
          ),
        ],
      ),
    );
  }

  /// ------------------------------
  /// Summary Card Shimmer
  /// ------------------------------
  Widget _summaryCard() {
    return Container(
      height: 90,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 16,
            width: 80,
            decoration: _box(),
          ),
          const Spacer(),
          Container(
            height: 20,
            width: 40,
            decoration: _box(),
          ),
        ],
      ),
    );
  }

  /// ------------------------------
  /// List Item Shimmer
  /// ------------------------------
  Widget _listItem() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            /// Avatar
            Container(
              height: 44,
              width: 44,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
            ),

            const SizedBox(width: 12),

            /// Name & Price
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(height: 14, width: 140, decoration: _box()),
                  const SizedBox(height: 6),
                  Container(height: 12, width: 100, decoration: _box()),
                ],
              ),
            ),

            /// Time
            Container(
              height: 12,
              width: 50,
              decoration: _box(),
            ),
          ],
        ),
      ),
    );
  }

  BoxDecoration _box() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(6),
    );
  }
}
