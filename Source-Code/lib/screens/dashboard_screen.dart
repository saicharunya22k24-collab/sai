import 'package:material_ui/material_ui.dart';

import '../core/app_localizations.dart';
import '../providers/subscription_controller.dart';
import '../providers/user_profile_controller.dart';
import '../widgets/language_selector.dart';
import '../widgets/profile_avatar.dart';
import 'premium_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    required this.onCalculate,
    this.onOpenWelcome,
  });

  final VoidCallback onCalculate;
  final VoidCallback? onOpenWelcome;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context);
    final subscription = SubscriptionScope.maybeOf(context);
    final profile = UserProfileScope.maybeOf(context)?.profile ?? const UserProfile();
    final isPremium = subscription?.isPremium ?? false;
    final gold = isDark ? const Color(0xFFF4C152) : const Color(0xFFD08D1A);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.appName,
                      style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.collectionPlanner,
                      style: theme.textTheme.titleMedium?.copyWith(color: colors.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              const LanguageButton(),
              const SizedBox(width: 8),
              Semantics(
                button: true,
                label: '${l10n.editProfile}: ${profile.displayName}',
                child: GestureDetector(
                  onTap: onOpenWelcome,
                  child: ProfileAvatar(
                    profile: profile,
                    size: 36,
                    isPremium: isPremium,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [colors.primary, colors.tertiary]),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.readyToPlan,
                  style: const TextStyle(color: Colors.white70, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.estimatePotential,
                  style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 18),
                FilledButton.icon(
                  onPressed: onCalculate,
                  style: FilledButton.styleFrom(backgroundColor: Colors.white, foregroundColor: colors.primary),
                  icon: const Icon(Icons.calculate),
                  label: Text(l10n.startCalculation),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const PremiumScreen(),
                  ),
                );
              },
              borderRadius: BorderRadius.circular(22),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF182422) : Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(
                    color: isPremium
                        ? gold.withValues(alpha: 0.65)
                        : colors.outlineVariant.withValues(alpha: isDark ? 0.45 : 0.7),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        color: gold.withValues(alpha: isDark ? 0.22 : 0.14),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(Icons.workspace_premium_rounded, color: gold, size: 26),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  isPremium ? l10n.premiumTitle : l10n.premiumBannerTitle,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                              if (isPremium) ...[
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: gold,
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: Text(
                                    l10n.premiumActiveBadge,
                                    style: const TextStyle(
                                      fontSize: 9.5,
                                      fontWeight: FontWeight.w900,
                                      color: Color(0xFF1E1603),
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 2),
                          Text(
                            isPremium
                                ? '${l10n.currentPlan}: ${subscription?.status.activePlan == SubscriptionPlan.yearly ? l10n.yearlyPlan : l10n.monthlyPlan}'
                                : l10n.premiumBannerSubtitle,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.chevron_right_rounded, color: colors.onSurfaceVariant),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
