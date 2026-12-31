import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Available RainWater Pro subscription billing cycles.
enum SubscriptionPlan {
  monthly,
  yearly;

  String get id => name;

  static SubscriptionPlan? fromId(String? id) {
    switch (id) {
      case 'monthly':
        return SubscriptionPlan.monthly;
      case 'yearly':
        return SubscriptionPlan.yearly;
      default:
        return null;
    }
  }

  String get priceLabel => switch (this) {
        SubscriptionPlan.monthly => r'$4.99',
        SubscriptionPlan.yearly => r'$39.99',
      };

  String get equivalentMonthlyLabel => switch (this) {
        SubscriptionPlan.monthly => r'$4.99',
        SubscriptionPlan.yearly => r'$3.33',
      };

  Duration get duration => switch (this) {
        SubscriptionPlan.monthly => const Duration(days: 30),
        SubscriptionPlan.yearly => const Duration(days: 365),
      };
}

/// Immutable snapshot of the user's current subscription status.
class SubscriptionStatus {
  const SubscriptionStatus({
    this.isActive = false,
    this.activePlan,
    this.purchaseDate,
    this.expiryDate,
    this.transactionId,
    this.paymentMethod,
  });

  static const SubscriptionStatus free = SubscriptionStatus();

  final bool isActive;
  final SubscriptionPlan? activePlan;
  final DateTime? purchaseDate;
  final DateTime? expiryDate;
  final String? transactionId;
  final String? paymentMethod;

  bool get isExpired {
    if (!isActive || expiryDate == null) return false;
    return DateTime.now().isAfter(expiryDate!);
  }

  bool get isEffectivelyActive => isActive && !isExpired && activePlan != null;
}

/// Manages local (offline-first demo) subscription purchases, restore, and cancellation.
class SubscriptionController extends ChangeNotifier {
  SubscriptionController({SubscriptionStatus initialStatus = SubscriptionStatus.free})
      : _status = initialStatus.isEffectivelyActive ? initialStatus : SubscriptionStatus.free;

  static const String keyIsActive = 'premium_is_active';
  static const String keyPlan = 'premium_plan';
  static const String keyPurchaseDate = 'premium_purchase_date';
  static const String keyExpiryDate = 'premium_expiry_date';
  static const String keyTransactionId = 'premium_transaction_id';
  static const String keyPaymentMethod = 'premium_payment_method';

  SubscriptionStatus _status;
  bool _isProcessing = false;

  SubscriptionStatus get status => _status;
  bool get isPremium => _status.isEffectivelyActive;
  bool get isProcessing => _isProcessing;

  /// Reads persisted subscription state from [SharedPreferences].
  static Future<SubscriptionStatus> loadFromPrefs([SharedPreferences? instance]) async {
    try {
      final prefs = instance ?? await SharedPreferences.getInstance();
      final isActive = prefs.getBool(keyIsActive) ?? false;
      final plan = SubscriptionPlan.fromId(prefs.getString(keyPlan));
      if (!isActive || plan == null) return SubscriptionStatus.free;

      final purchaseStr = prefs.getString(keyPurchaseDate);
      final expiryStr = prefs.getString(keyExpiryDate);
      final purchaseDate = purchaseStr == null ? null : DateTime.tryParse(purchaseStr);
      final expiryDate = expiryStr == null ? null : DateTime.tryParse(expiryStr);

      final loaded = SubscriptionStatus(
        isActive: true,
        activePlan: plan,
        purchaseDate: purchaseDate,
        expiryDate: expiryDate,
        transactionId: prefs.getString(keyTransactionId),
        paymentMethod: prefs.getString(keyPaymentMethod),
      );
      return loaded.isEffectivelyActive ? loaded : SubscriptionStatus.free;
    } catch (_) {
      return SubscriptionStatus.free;
    }
  }

  /// Completes a simulated subscription purchase and persists the receipt locally.
  Future<SubscriptionStatus> purchasePlan(
    SubscriptionPlan plan, {
    required String paymentMethod,
    Duration processingDelay = const Duration(milliseconds: 650),
  }) async {
    if (_isProcessing) return _status;

    _isProcessing = true;
    notifyListeners();

    try {
      if (processingDelay > Duration.zero) {
        await Future<void>.delayed(processingDelay);
      }

      final now = DateTime.now();
      final expiry = now.add(plan.duration);
      final txId = _generateTransactionId(now);

      final nextStatus = SubscriptionStatus(
        isActive: true,
        activePlan: plan,
        purchaseDate: now,
        expiryDate: expiry,
        transactionId: txId,
        paymentMethod: paymentMethod,
      );

      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool(keyIsActive, true);
        await prefs.setString(keyPlan, plan.id);
        await prefs.setString(keyPurchaseDate, now.toIso8601String());
        await prefs.setString(keyExpiryDate, expiry.toIso8601String());
        await prefs.setString(keyTransactionId, txId);
        await prefs.setString(keyPaymentMethod, paymentMethod);
      } catch (_) {
        // Non-fatal if local storage is unavailable.
      }

      _status = nextStatus;
      return nextStatus;
    } finally {
      _isProcessing = false;
      notifyListeners();
    }
  }

  /// Checks local storage for an active subscription and restores it if valid.
  Future<bool> restorePurchase() async {
    if (_isProcessing) return isPremium;

    _isProcessing = true;
    notifyListeners();

    try {
      final loaded = await loadFromPrefs();
      _status = loaded;
      return loaded.isEffectivelyActive;
    } finally {
      _isProcessing = false;
      notifyListeners();
    }
  }

  /// Cancels the active demo subscription and clears persisted receipt fields.
  Future<void> cancelSubscription() async {
    if (_isProcessing) return;

    _isProcessing = true;
    notifyListeners();

    try {
      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool(keyIsActive, false);
        await prefs.remove(keyPlan);
        await prefs.remove(keyPurchaseDate);
        await prefs.remove(keyExpiryDate);
        await prefs.remove(keyTransactionId);
        await prefs.remove(keyPaymentMethod);
      } catch (_) {
        // Non-fatal if local storage is unavailable.
      }
      _status = SubscriptionStatus.free;
    } finally {
      _isProcessing = false;
      notifyListeners();
    }
  }

  static String _generateTransactionId(DateTime now) {
    final y = now.year.toString().padLeft(4, '0');
    final m = now.month.toString().padLeft(2, '0');
    final d = now.day.toString().padLeft(2, '0');
    final suffix = (1000 + math.Random().nextInt(9000)).toString();
    return 'RW-$y$m$d-$suffix';
  }
}

/// Exposes [SubscriptionController] to descendant widgets.
class SubscriptionScope extends InheritedNotifier<SubscriptionController> {
  const SubscriptionScope({
    super.key,
    required SubscriptionController controller,
    required super.child,
  }) : super(notifier: controller);

  static SubscriptionController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<SubscriptionScope>();
    assert(scope != null, 'No SubscriptionScope found in widget tree.');
    return scope!.notifier!;
  }

  static SubscriptionController? maybeOf(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<SubscriptionScope>()?.notifier;
  }
}
