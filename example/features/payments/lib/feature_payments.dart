/// Payments feature module: the send-money flow.
library;

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:glide_router/glide_router.dart';
import 'package:payments_api/payments_api.dart';

/// Registers the payments routes.
///
/// Lazy: it lists the routes other features open, so it registers and sets
/// up only when the send-money flow first opens.
class PaymentsModule extends NavModule {
  /// Creates the module.
  const PaymentsModule();

  @override
  Set<Type> get routeTypes => const {SendMoneyFlow};

  @override
  FutureOr<void> onEnter() {
    // Where a real module would open its database or DI scope.
    debugPrint('[payments] set up');
  }

  @override
  void onExit() => debugPrint('[payments] torn down');

  @override
  void register(NavRegistry routes) {
    routes
      // A flow: its steps stack inside it, and it closes as a whole with a
      // Payment. It covers the whole app, tabs included.
      ..addFlow<SendMoneyFlow>(
        (_) => const _RecipientStep(),
        presentation: const CoverPresentation(),
        link: RouteLink('/send', decode: (_) => const SendMoneyFlow()),
      )
      // Steps are routes private to this feature.
      ..add<_RecipientStep>((context, _) => const _Recipients())
      ..add<_AmountStep>(
        (context, step) => _Amount(to: step.to),
        transition: RouteTransitions.sharedAxis(
          SharedAxis.horizontal,
          fillColor: const Color(0xFFFDF7FF),
        ),
      )
      ..add<_ConfirmStep>(
        (context, step) => _Confirm(payment: step.payment),
        transition: RouteTransitions.sharedAxis(
          SharedAxis.horizontal,
          fillColor: const Color(0xFFFDF7FF),
        ),
      );
  }
}

class _RecipientStep extends NavRoute<void> {
  const _RecipientStep();
}

class _AmountStep extends NavRoute<void> {
  const _AmountStep(this.to);
  final String to;
}

class _ConfirmStep extends NavRoute<void> {
  const _ConfirmStep(this.payment);
  final Payment payment;
}

class _Step extends StatelessWidget {
  const _Step({required this.title, required this.step, required this.child});

  final String title;
  final int step;
  final Widget child;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      // Leaves the whole flow, from any step.
      leading: IconButton(
        tooltip: 'Cancel',
        icon: const Icon(Icons.close_rounded),
        onPressed: () => NavFlow.of(context).complete(),
      ),
      title: Text(title),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(4),
        child: LinearProgressIndicator(value: step / 3),
      ),
    ),
    body: child,
  );
}

class _Recipients extends StatelessWidget {
  const _Recipients();

  @override
  Widget build(BuildContext context) => _Step(
    title: 'Send to',
    step: 1,
    child: ListView(
      children: [
        for (final String name in const ['Sam', 'Ada', 'Grace', 'Linus'])
          ListTile(
            leading: CircleAvatar(child: Text(name[0])),
            title: Text(name),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () => context.nav.push(_AmountStep(name)),
          ).reactToTransitions(),
      ],
    ),
  );
}

class _Amount extends StatelessWidget {
  const _Amount({required this.to});

  final String to;

  @override
  Widget build(BuildContext context) => _Step(
    title: 'How much to $to?',
    step: 2,
    child: ListView(
      children: [
        for (final int amount in const [5, 20, 50, 100])
          ListTile(
            title: Text('£$amount'),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () =>
                context.nav.push(_ConfirmStep(Payment(to: to, amount: amount))),
          ).reactToTransitions(),
      ],
    ),
  );
}

class _Confirm extends StatelessWidget {
  const _Confirm({required this.payment});

  final Payment payment;

  @override
  Widget build(BuildContext context) => _Step(
    title: 'Confirm',
    step: 3,
    child: Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 24,
        children: [
          Text(
            'Send $payment?',
            style: Theme.of(context).textTheme.headlineSmall,
          ).reactToTransitions(),
          FilledButton(
            // Closes the whole flow; whoever opened it gets the payment.
            onPressed: () => NavFlow.of(context).complete(payment),
            child: const Text('Send'),
          ).reactToTransitions(),
        ],
      ),
    ),
  );
}
