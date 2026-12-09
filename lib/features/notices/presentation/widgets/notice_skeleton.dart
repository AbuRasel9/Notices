import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/shimmer_box.dart';

/// Skeleton loading list matching the geometry of [NoticeCard] so content
/// settles smoothly without layout jumps once notices load.
class NoticeSkeleton extends StatelessWidget {
  const NoticeSkeleton({super.key, this.itemCount = 6});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      key: const Key('notice_skeleton_list'),
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.xs,
        AppSpacing.md,
        AppSpacing.xl,
      ),
      itemCount: itemCount,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
      itemBuilder: (context, index) => _NoticeSkeletonCard(isFirst: index < 2),
    );
  }
}

class _NoticeSkeletonCard extends StatelessWidget {
  const _NoticeSkeletonCard({required this.isFirst});

  final bool isFirst;

  @override
  Widget build(BuildContext context) {
    final colors = context.noticeColors;

    return Container(
      padding: AppSpacing.cardPadding,
      decoration: BoxDecoration(
        color: colors.readCardBackground,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: colors.readCardBorder),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const ShimmerBox(
            width: AppSpacing.iconBoxSize,
            height: AppSpacing.iconBoxSize,
            borderRadius: AppSpacing.radiusSm,
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Expanded(
                      child: ShimmerBox(
                        height: 16,
                        width: isFirst ? 190 : 160,
                        borderRadius: AppSpacing.radiusXs,
                      ),
                    ),
                    if (isFirst) ...<Widget>[
                      const SizedBox(width: AppSpacing.sm),
                      const ShimmerBox(
                        width: 44,
                        height: 20,
                        borderRadius: AppSpacing.radiusPill,
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: AppSpacing.xs + 2),
                const ShimmerBox(
                  width: 135,
                  height: 12,
                  borderRadius: AppSpacing.radiusXs,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
