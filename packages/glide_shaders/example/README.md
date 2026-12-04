# glide_shaders example

```dart
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:glide_shaders/glide_shaders.dart';
import 'package:glide_transitions/glide_transitions.dart';

void main() {
  // Optional: before the shaders load, a transition fades instead.
  unawaited(ShaderTransitions.load());
  runApp(const MaterialApp(home: Home()));
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Center(
      child: Builder(
        builder: (button) => FilledButton(
          onPressed: () => Navigator.of(button).push(
            TransitionPageRoute<void>(
              // The page spreads out from the button as a ring of water.
              transition: ShaderTransitions.ripple(
                origin: TransitionOrigin.of(button),
              ),
              builder: (_) => const Scaffold(body: Center(child: Text('Hi'))),
            ),
          ),
          child: const Text('Ripple'),
        ),
      ),
    ),
  );
}
```
