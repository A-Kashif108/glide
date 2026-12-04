/// Contract for the payments feature: the routes other features open.
library;

import 'package:flutter/foundation.dart';
import 'package:glide_router/glide_router.dart';

/// A finished payment.
@immutable
class Payment {
  /// Describes a payment.
  const Payment({required this.to, required this.amount});

  /// Who was paid.
  final String to;

  /// How much, in pounds.
  final int amount;

  @override
  String toString() => '£$amount to $to';
}

/// The send-money flow: pick someone, an amount, confirm. Returns the
/// payment, or null if the user backed out.
class SendMoneyFlow extends NavRoute<Payment> {
  /// Starts the flow.
  const SendMoneyFlow();
}

/// Every route in this contract, for checking that an app registers them.
const List<Type> paymentsRoutes = [SendMoneyFlow];
