import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';
import 'package:technician/config/helper/dimens_helper.dart';

class AssignJobCardShimmer extends StatelessWidget {
  const AssignJobCardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(DimensHelper.dimens_12),
        ),
        padding: const EdgeInsets.all(DimensHelper.dimens_16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 100,
                  height: 20,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(DimensHelper.dimens_8),
                  ),
                ),
                Container(
                  width: 60,
                  height: 20,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(DimensHelper.dimens_8),
                  ),
                ),
              ],
            ),
            Container(
              margin: const EdgeInsets.symmetric(vertical: DimensHelper.dimens_14),
              width: double.maxFinite,
              height: 1.4,
              color: Colors.white,
            ),
            Row(
              children: [
                _buildShimmerBlock(),
                hGap(4.0.w),
                _buildShimmerBlock(),
              ],
            ),
            vGap(DimensHelper.dimens_10),
            vGap(DimensHelper.dimens_4),
            Row(
              children: [
                _buildShimmerBlock(),
                hGap(4.0.w),
                _buildShimmerBlock(),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildShimmerBlock() {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 80,
            height: 12,
            color: Colors.white,
          ),
          const SizedBox(height: 4),
          Container(
            width: double.infinity,
            height: 16,
            color: Colors.white,
          ),
        ],
      ),
    );
  }
}
