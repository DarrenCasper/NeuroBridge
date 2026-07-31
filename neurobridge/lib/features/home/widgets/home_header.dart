import 'package:flutter/material.dart';
import 'package:neurobridge/core/theme/app_colors.dart';
import 'package:neurobridge/core/theme/app_spacing.dart';
import 'package:neurobridge/core/theme/app_typography.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({
    required this.childEmoji,
    required this.childName,
    required this.greeting,
    required this.caregiverName,
    required this.hasUnreadNotification,
    required this.onAvatarTap,
    required this.onBellTap,
    super.key,
  });

  final String childEmoji;
  final String childName;
  final String greeting;
  final String caregiverName;
  final bool hasUnreadNotification;
  final VoidCallback onAvatarTap;
  final VoidCallback onBellTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final type = context.type;

    return Row(
      children: [
        Semantics(
          button: true,
          label: 'Ganti profil anak, saat ini $childName',
          child: InkWell(
            onTap: onAvatarTap,
            customBorder: const CircleBorder(),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xs),
              child: CircleAvatar(
                radius: 24,
                backgroundColor: colors.irisWash,
                child: ExcludeSemantics(
                  child: Text(
                    childEmoji,
                    style: const TextStyle(fontSize: 24),
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$greeting, $caregiverName',
                style: type.title,
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                'Memantau $childName',
                style: type.caption.copyWith(color: colors.slate),
              ),
            ],
          ),
        ),
        Semantics(
          button: true,
          label: hasUnreadNotification
              ? 'Notifikasi, ada yang belum dibaca'
              : 'Notifikasi',
          child: InkWell(
            onTap: onBellTap,
            customBorder: const CircleBorder(),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.sm),
              child: ExcludeSemantics(
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Icon(
                      Icons.notifications_outlined,
                      color: colors.ink,
                      size: 26,
                    ),
                    if (hasUnreadNotification)
                      Positioned(
                        top: -2,
                        right: -2,
                        child: Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            color: colors.iris,
                            shape: BoxShape.circle,
                            border: Border.all(color: colors.canvas, width: 2),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
