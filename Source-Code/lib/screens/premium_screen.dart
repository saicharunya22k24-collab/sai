import 'package:material_ui/material_ui.dart';

import '../core/app_localizations.dart';
import '../providers/subscription_controller.dart';

/// Premium subscription screen with Monthly and Yearly plans and a working demo checkout.
class PremiumScreen extends StatefulWidget {
  const PremiumScreen({
    super.key,
    this.processingDelay = const Duration(milliseconds: 650),
  });

  /// Configurable checkout processing delay (shortened in widget tests).
  final Duration processingDelay;

  @override
  State<PremiumScreen> createState() => _PremiumScreenState();
}

class _PremiumScreenState extends State<PremiumScreen> {
  SubscriptionPlan _selectedPlan = SubscriptionPlan.yearly;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final activePlan = SubscriptionScope.maybeOf(context)?.status.activePlan;
    if (activePlan != null) {
      _selectedPlan = activePlan;
    }
  }

  Future<void> _openCheckout(SubscriptionController controller, AppLocalizations l10n) async {
    final paymentMethod = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _CheckoutSheet(
        plan: _selectedPlan,
        l10n: l10n,
      ),
    );

    if (paymentMethod == null || !mounted) return;

    final receipt = await controller.purchasePlan(
      _selectedPlan,
      paymentMethod: paymentMethod,
      processingDelay: widget.processingDelay,
    );

    if (!mounted || !receipt.isEffectivelyActive) return;

    await showDialog<void>(
      context: context,
      builder: (dialogContext) => _SuccessDialog(
        receipt: receipt,
        l10n: l10n,
      ),
    );
  }

  Future<void> _handleRestore(SubscriptionController controller, AppLocalizations l10n) async {
    final restored = await controller.restorePurchase();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(restored ? l10n.purchaseRestored : l10n.noActivePurchaseFound),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _handleCancel(SubscriptionController controller, AppLocalizations l10n) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.cancelConfirmTitle),
        content: Text(l10n.cancelConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.keepPlan),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(dialogContext).colorScheme.error,
              foregroundColor: Theme.of(dialogContext).colorScheme.onError,
            ),
            child: Text(l10n.confirmCancel),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;
    await controller.cancelSubscription();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.subscriptionCanceled),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context);
    final controller = SubscriptionScope.of(context);
    final status = controller.status;
    final gold = isDark ? const Color(0xFFF4C152) : const Color(0xFFD08D1A);
    final isCurrentSelected = status.isEffectivelyActive && status.activePlan == _selectedPlan;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.premiumTitle,
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          TextButton(
            onPressed: controller.isProcessing ? null : () => _handleRestore(controller, l10n),
            child: Text(l10n.restorePurchase),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
              children: [
                _HeroBanner(
                  l10n: l10n,
                  gold: gold,
                  isDark: isDark,
                  isActive: status.isEffectivelyActive,
                ),
                if (status.isEffectivelyActive) ...[
                  const SizedBox(height: 16),
                  _ActivePlanCard(
                    status: status,
                    l10n: l10n,
                    gold: gold,
                    isDark: isDark,
                    onCancel: controller.isProcessing
                        ? null
                        : () => _handleCancel(controller, l10n),
                  ),
                ],
                const SizedBox(height: 22),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final useRow = constraints.maxWidth >= 380;
                    final yearlyCard = _PlanCard(
                      plan: SubscriptionPlan.yearly,
                      title: l10n.yearlyPlan,
                      price: SubscriptionPlan.yearly.priceLabel,
                      period: l10n.perYear,
                      subtitle: l10n.billedYearly,
                      badge: l10n.bestValueSave,
                      selected: _selectedPlan == SubscriptionPlan.yearly,
                      isActive: status.isEffectivelyActive &&
                          status.activePlan == SubscriptionPlan.yearly,
                      gold: gold,
                      isDark: isDark,
                      onTap: () => setState(() => _selectedPlan = SubscriptionPlan.yearly),
                    );
                    final monthlyCard = _PlanCard(
                      plan: SubscriptionPlan.monthly,
                      title: l10n.monthlyPlan,
                      price: SubscriptionPlan.monthly.priceLabel,
                      period: l10n.perMonth,
                      subtitle: l10n.billedMonthly,
                      selected: _selectedPlan == SubscriptionPlan.monthly,
                      isActive: status.isEffectivelyActive &&
                          status.activePlan == SubscriptionPlan.monthly,
                      gold: gold,
                      isDark: isDark,
                      onTap: () => setState(() => _selectedPlan = SubscriptionPlan.monthly),
                    );

                    if (useRow) {
                      return IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(child: monthlyCard),
                            const SizedBox(width: 12),
                            Expanded(child: yearlyCard),
                          ],
                        ),
                      );
                    }
                    return Column(
                      children: [
                        yearlyCard,
                        const SizedBox(height: 12),
                        monthlyCard,
                      ],
                    );
                  },
                ),
                const SizedBox(height: 24),
                Text(
                  l10n.includedTitle,
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 12),
                _FeatureListCard(l10n: l10n, isDark: isDark),
                const SizedBox(height: 22),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        colors: isCurrentSelected
                            ? [
                                colors.surfaceContainerHighest,
                                colors.surfaceContainerHighest,
                              ]
                            : [colors.primary, colors.tertiary],
                      ),
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: isCurrentSelected
                          ? null
                          : [
                              BoxShadow(
                                color: colors.primary.withValues(alpha: isDark ? 0.30 : 0.28),
                                blurRadius: 18,
                                offset: const Offset(0, 8),
                              ),
                            ],
                    ),
                    child: FilledButton(
                      onPressed: (controller.isProcessing || isCurrentSelected)
                          ? null
                          : () => _openCheckout(controller, l10n),
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        disabledBackgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        surfaceTintColor: Colors.transparent,
                        foregroundColor: Colors.white,
                        disabledForegroundColor: colors.onSurfaceVariant,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                      child: controller.isProcessing
                          ? const SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.5,
                                color: Colors.white,
                              ),
                            )
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  isCurrentSelected
                                      ? Icons.verified_rounded
                                      : Icons.workspace_premium_rounded,
                                  size: 20,
                                ),
                                const SizedBox(width: 8),
                                Flexible(
                                  child: Text(
                                    isCurrentSelected
                                        ? l10n.currentPlan
                                        : '${l10n.subscribeNow} • ${_selectedPlan.priceLabel}'
                                            '${_selectedPlan == SubscriptionPlan.yearly ? l10n.perYear : l10n.perMonth}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 15.5,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                if (isCurrentSelected)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Text(
                      l10n.planActiveMessage,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                Text(
                  l10n.demoCheckoutNote,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _HeroBanner extends StatelessWidget {
  const _HeroBanner({
    required this.l10n,
    required this.gold,
    required this.isDark,
    required this.isActive,
  });

  final AppLocalizations l10n;
  final Color gold;
  final bool isDark;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? const [Color(0xFF0F4C54), Color(0xFF173847)]
              : [colors.primary, colors.tertiary],
        ),
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: colors.primary.withValues(alpha: isDark ? 0.25 : 0.22),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: gold.withValues(alpha: 0.22),
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: gold.withValues(alpha: 0.55)),
                ),
                child: Icon(Icons.workspace_premium_rounded, color: gold, size: 28),
              ),
              const Spacer(),
              if (isActive)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: gold,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    l10n.premiumActiveBadge,
                    style: const TextStyle(
                      color: Color(0xFF1E1603),
                      fontSize: 11,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.6,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            l10n.premiumHeroTitle,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 26,
              height: 1.15,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.premiumHeroSubtitle,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.86),
              fontSize: 14.5,
              height: 1.45,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActivePlanCard extends StatelessWidget {
  const _ActivePlanCard({
    required this.status,
    required this.l10n,
    required this.gold,
    required this.isDark,
    required this.onCancel,
  });

  final SubscriptionStatus status;
  final AppLocalizations l10n;
  final Color gold;
  final bool isDark;
  final VoidCallback? onCancel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final planName = status.activePlan == SubscriptionPlan.yearly
        ? l10n.yearlyPlan
        : l10n.monthlyPlan;
    final expiry = status.expiryDate == null ? '-' : _formatDate(status.expiryDate!);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF182422) : const Color(0xFFFFFBF2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: gold.withValues(alpha: isDark ? 0.45 : 0.55)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.verified_rounded, color: gold, size: 22),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  '${l10n.currentPlan}: $planName',
                  style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                ),
              ),
              TextButton(
                onPressed: onCancel,
                style: TextButton.styleFrom(
                  foregroundColor: colors.error,
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  minimumSize: const Size(0, 32),
                ),
                child: Text(l10n.cancelSubscription),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 16,
            runSpacing: 6,
            children: [
              if (status.transactionId != null)
                Text(
                  '${l10n.transactionIdLabel}: ${status.transactionId}',
                  style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                ),
              Text(
                '${l10n.validUntilLabel}: $expiry',
                style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  const _PlanCard({
    required this.plan,
    required this.title,
    required this.price,
    required this.period,
    required this.subtitle,
    required this.selected,
    required this.isActive,
    required this.gold,
    required this.isDark,
    required this.onTap,
    this.badge,
  });

  final SubscriptionPlan plan;
  final String title;
  final String price;
  final String period;
  final String subtitle;
  final String? badge;
  final bool selected;
  final bool isActive;
  final Color gold;
  final bool isDark;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final highlightColor = plan == SubscriptionPlan.yearly ? gold : colors.primary;

    return Semantics(
      button: true,
      selected: selected,
      label: '$title $price $period',
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(22),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: selected
                  ? highlightColor.withValues(alpha: isDark ? 0.16 : 0.08)
                  : isDark
                      ? colors.surfaceContainerHigh.withValues(alpha: 0.45)
                      : Colors.white,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                color: selected
                    ? highlightColor
                    : colors.outlineVariant.withValues(alpha: isDark ? 0.4 : 0.7),
                width: selected ? 2.0 : 1.0,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                      ),
                    ),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 22,
                      height: 22,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: selected ? highlightColor : Colors.transparent,
                        border: Border.all(
                          color: selected
                              ? highlightColor
                              : colors.outlineVariant.withValues(alpha: 0.9),
                          width: 1.6,
                        ),
                      ),
                      child: selected
                          ? Icon(
                              Icons.check_rounded,
                              size: 14,
                              color: plan == SubscriptionPlan.yearly && isDark
                                  ? const Color(0xFF1E1603)
                                  : Colors.white,
                            )
                          : null,
                    ),
                  ],
                ),
                if (badge != null) ...[
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: gold.withValues(alpha: isDark ? 0.25 : 0.16),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      badge!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.4,
                        color: isDark ? gold : const Color(0xFF915E06),
                      ),
                    ),
                  ),
                ] else
                  const SizedBox(height: 26),
                const SizedBox(height: 12),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      price,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w900,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 3),
                      child: Text(
                        period,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  subtitle,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                    height: 1.3,
                  ),
                ),
                if (isActive) ...[
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Icon(Icons.check_circle_rounded, size: 14, color: highlightColor),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          AppLocalizations.of(context).premiumActiveBadge,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            color: highlightColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FeatureListCard extends StatelessWidget {
  const _FeatureListCard({
    required this.l10n,
    required this.isDark,
  });

  final AppLocalizations l10n;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final features = [
      (Icons.all_inclusive_rounded, l10n.featureUnlimited),
      (Icons.picture_as_pdf_rounded, l10n.featureExport),
      (Icons.insights_rounded, l10n.featureAnalytics),
      (Icons.roofing_rounded, l10n.featureMultiRoof),
      (Icons.auto_awesome_rounded, l10n.featureAdFree),
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: isDark ? colors.surfaceContainerHigh.withValues(alpha: 0.45) : Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: colors.outlineVariant.withValues(alpha: isDark ? 0.35 : 0.6),
        ),
      ),
      child: Column(
        children: [
          for (int i = 0; i < features.length; i++) ...[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: colors.primary.withValues(alpha: isDark ? 0.20 : 0.10),
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: Icon(features[i].$1, size: 19, color: colors.primary),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      features[i].$2,
                      style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                    ),
                  ),
                  Icon(Icons.check_rounded, size: 18, color: colors.primary),
                ],
              ),
            ),
            if (i < features.length - 1)
              Divider(
                height: 1,
                color: colors.outlineVariant.withValues(alpha: 0.35),
              ),
          ],
        ],
      ),
    );
  }
}

class _CheckoutSheet extends StatefulWidget {
  const _CheckoutSheet({
    required this.plan,
    required this.l10n,
  });

  final SubscriptionPlan plan;
  final AppLocalizations l10n;

  @override
  State<_CheckoutSheet> createState() => _CheckoutSheetState();
}

class _CheckoutSheetState extends State<_CheckoutSheet> {
  static const List<(String id, String label, IconData icon)> _methods = [
    ('upi', 'UPI / Instant Pay', Icons.qr_code_2_rounded),
    ('card', 'Credit / Debit Card', Icons.credit_card_rounded),
    ('play', 'Store Billing (Demo)', Icons.account_balance_wallet_rounded),
  ];

  String _selectedMethod = _methods.first.$1;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final l10n = widget.l10n;
    final planName = widget.plan == SubscriptionPlan.yearly ? l10n.yearlyPlan : l10n.monthlyPlan;
    final period = widget.plan == SubscriptionPlan.yearly ? l10n.perYear : l10n.perMonth;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF141D1F) : const Color(0xFFFBFEFE),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        border: Border.all(
          color: colors.outlineVariant.withValues(alpha: isDark ? 0.35 : 0.6),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 42,
              height: 4,
              decoration: BoxDecoration(
                color: colors.onSurfaceVariant.withValues(alpha: 0.35),
                borderRadius: BorderRadius.circular(999),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.checkoutTitle,
                  style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                ),
              ),
              IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.close_rounded),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: colors.primary.withValues(alpha: isDark ? 0.16 : 0.08),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: colors.primary.withValues(alpha: 0.28)),
            ),
            child: Row(
              children: [
                Icon(Icons.workspace_premium_rounded, color: colors.primary),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    '${l10n.premiumTitle} • $planName',
                    style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                  ),
                ),
                Text(
                  '${widget.plan.priceLabel} $period',
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: colors.primary,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(
            l10n.paymentMethodLabel,
            style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          for (final method in _methods) ...[
            InkWell(
              onTap: () => setState(() => _selectedMethod = method.$1),
              borderRadius: BorderRadius.circular(14),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: _selectedMethod == method.$1
                      ? colors.primary.withValues(alpha: isDark ? 0.18 : 0.08)
                      : isDark
                          ? colors.surfaceContainerHigh.withValues(alpha: 0.45)
                          : Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: _selectedMethod == method.$1
                        ? colors.primary
                        : colors.outlineVariant.withValues(alpha: 0.55),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(method.$3, size: 20, color: colors.primary),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        method.$2,
                        style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                      ),
                    ),
                    Icon(
                      _selectedMethod == method.$1
                          ? Icons.radio_button_checked_rounded
                          : Icons.radio_button_off_rounded,
                      color: _selectedMethod == method.$1
                          ? colors.primary
                          : colors.onSurfaceVariant,
                    ),
                  ],
                ),
              ),
            ),
          ],
          const SizedBox(height: 6),
          Text(
            l10n.demoCheckoutNote,
            style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: FilledButton.icon(
              onPressed: () {
                final label = _methods.firstWhere((m) => m.$1 == _selectedMethod).$2;
                Navigator.of(context).pop(label);
              },
              icon: const Icon(Icons.lock_outline_rounded, size: 18),
              label: Text(
                l10n.confirmPurchase,
                style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15.5),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SuccessDialog extends StatelessWidget {
  const _SuccessDialog({
    required this.receipt,
    required this.l10n,
  });

  final SubscriptionStatus receipt;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final planName =
        receipt.activePlan == SubscriptionPlan.yearly ? l10n.yearlyPlan : l10n.monthlyPlan;
    final expiry = receipt.expiryDate == null ? '-' : _formatDate(receipt.expiryDate!);

    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: colors.primary.withValues(alpha: 0.14),
            ),
            child: Icon(Icons.check_circle_rounded, color: colors.primary, size: 40),
          ),
          const SizedBox(height: 14),
          Text(
            l10n.purchaseSuccessTitle,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 6),
          Text(
            l10n.purchaseSuccessBody,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: colors.surfaceContainerHighest.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              children: [
                _ReceiptRow(label: l10n.currentPlan, value: planName),
                const SizedBox(height: 6),
                _ReceiptRow(
                  label: l10n.transactionIdLabel,
                  value: receipt.transactionId ?? '-',
                ),
                const SizedBox(height: 6),
                _ReceiptRow(label: l10n.validUntilLabel, value: expiry),
              ],
            ),
          ),
        ],
      ),
      actions: [
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.done),
          ),
        ),
      ],
    );
  }
}

class _ReceiptRow extends StatelessWidget {
  const _ReceiptRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        Text(
          value,
          style: theme.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w800),
        ),
      ],
    );
  }
}

String _formatDate(DateTime date) {
  final y = date.year.toString().padLeft(4, '0');
  final m = date.month.toString().padLeft(2, '0');
  final d = date.day.toString().padLeft(2, '0');
  return '$y-$m-$d';
}
