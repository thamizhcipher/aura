import 'package:flutter/material.dart';
import 'package:app/core/theme/design_system.dart';

class FeatureTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  const FeatureTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AuraSpacing.md),
      child: Material(
        color: AuraColors.surface,
        borderRadius: BorderRadius.circular(AuraRadius.lg),
        elevation: 0,
        child: InkWell(
          borderRadius: BorderRadius.circular(AuraRadius.lg),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AuraSpacing.lg),
            child: Row(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: AuraColors.primary.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(AuraRadius.md),
                  ),
                  child: Icon(
                    icon,
                    color: AuraColors.primary,
                    size: 28,
                  ),
                ),

                const SizedBox(width: AuraSpacing.md),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),

                      const SizedBox(height: AuraSpacing.xs),

                      Text(
                        subtitle,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),

                const Icon(
                  Icons.chevron_right_rounded,
                  color: AuraColors.textSecondary,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}