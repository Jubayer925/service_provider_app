import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class PendingServiceDetailsShimmer extends StatelessWidget {
  const PendingServiceDetailsShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// 🔹 Top Image
            Container(
              height: 180,
              width: double.infinity,
              decoration: _box(radius: 16),
            ),

            const SizedBox(height: 16),

            /// 🔹 Title
            Container(height: 18, width: double.infinity, decoration: _box()),
            const SizedBox(height: 8),
            Container(height: 18, width: 260, decoration: _box()),

            const SizedBox(height: 16),

            /// 🔹 Budget
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(height: 14, width: 80, decoration: _box()),
                Container(height: 14, width: 60, decoration: _box()),
              ],
            ),

            const SizedBox(height: 16),

            /// 🔹 Details rows
            _infoRow(),
            _infoRow(),
            _infoRow(),
            _infoRow(),
            _infoRow(),

            const SizedBox(height: 24),

            /// 🔹 Client Information title
            Container(height: 16, width: 160, decoration: _box()),

            const SizedBox(height: 12),

            /// 🔹 Client Card
            Container(
              padding: const EdgeInsets.all(12),
              decoration: _box(radius: 12),
              child: Row(
                children: [
                  Container(
                    height: 44,
                    width: 44,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(height: 14, width: 120, decoration: _box()),
                        const SizedBox(height: 6),
                        Container(height: 12, width: 160, decoration: _box()),
                      ],
                    ),
                  ),
                  Container(height: 12, width: 70, decoration: _box()),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// 🔹 Final Cost
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(height: 16, width: 100, decoration: _box()),
                Container(height: 16, width: 80, decoration: _box()),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// ------------------------------
  /// Info Row
  /// ------------------------------
  Widget _infoRow() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(height: 14, width: 120, decoration: _box()),
          Container(height: 14, width: 120, decoration: _box()),
        ],
      ),
    );
  }

  BoxDecoration _box({double radius = 6}) {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(radius),
    );
  }
}
