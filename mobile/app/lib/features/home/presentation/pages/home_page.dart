import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:app/shared/widgets/feature_tile.dart';
import 'package:app/core/theme/design_system.dart';

class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AuraColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(
            horizontal: AuraSpacing.lg,
            vertical: AuraSpacing.xl,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header section with welcome text and avatar status
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Welcome Back, Bharathi",
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                color: AuraColors.textSecondary,
                              ),
                        ),
                        const SizedBox(height: AuraSpacing.xs),
                        Text(
                          "What can I help you with? 👋",
                          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                                height: 1.25,
                              ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AuraSpacing.md),
                  // Glowing status avatar
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: AuraColors.surface,
                      borderRadius: BorderRadius.circular(AuraRadius.md),
                      border: Border.all(
                        color: AuraColors.primary.withValues(alpha: 0.1),
                        width: 1,
                      ),
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        const Icon(
                          Icons.insights_rounded,
                          color: AuraColors.primary,
                          size: 24,
                        ),
                        Positioned(
                          right: 8,
                          top: 8,
                          child: Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: AuraColors.success,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AuraSpacing.xl),

              // Search bar indicator
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AuraSpacing.md,
                  vertical: AuraSpacing.md,
                ),
                decoration: BoxDecoration(
                  color: AuraColors.surface,
                  borderRadius: BorderRadius.circular(AuraRadius.md),
                  border: Border.all(
                    color: AuraColors.primary.withValues(alpha: 0.05),
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.search_rounded,
                      color: AuraColors.textSecondary,
                    ),
                    const SizedBox(width: AuraSpacing.sm),
                    Text(
                      "Search features or ask anything...",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AuraColors.textSecondary.withValues(alpha: 0.7),
                          ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AuraSpacing.xl),

              // Capabilities title
              Text(
                "SYSTEM CAPABILITIES",
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: AuraColors.textSecondary,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.0,
                    ),
              ),
              const SizedBox(height: AuraSpacing.md),

              // Feature list
              FeatureTile(
                title: "Memory",
                subtitle: "Remember your decisions and preferences",
                icon: Icons.psychology_rounded,
                onTap: () => context.push(
                  '/memory',
                ),
              ),
              FeatureTile(
                title: "Knowledge",
                subtitle: "Import and search knowledge instantly",
                icon: Icons.description_rounded,
                onTap: () => context.push(
                  '/knowledge',
                ),
              ),
              FeatureTile(
                title: "Chat",
                subtitle: "Interact and talk naturally with AURA",
                icon: Icons.chat_bubble_rounded,
                onTap: () => context.push(
                  '/chat',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
