# glide_transitions example

```dart
import 'package:flutter/material.dart';
import 'package:glide_transitions/glide_transitions.dart';

void main() => runApp(const MaterialApp(home: Home()));

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Center(
      child: Builder(
        builder: (button) => FilledButton(
          // The tapped button grows into the page; swipe back (iOS) or
          // predictive back (Android) plays it in reverse.
          onPressed: () => Navigator.of(button).push(
            TransitionPageRoute<void>(
              transition: RouteTransitions.containerTransform(
                origin: TransitionOrigin.of(button),
              ),
              builder: (_) => const Detail(),
            ),
          ),
          child: const Text('Open'),
        ),
      ),
    ),
  );
}

class Detail extends StatelessWidget {
  const Detail({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Detail')),
    body: Center(
      child: FilledButton(
        // A sheet is a route: it returns a result and closes with back.
        onPressed: () async {
          final String? choice = await Navigator.of(context).push(
            TransitionPageRoute<String>(
              presentation: const SheetPresentation(),
              builder: (sheet) => ListTile(
                title: const Text('Newest first'),
                onTap: () => Navigator.of(sheet).pop('newest'),
              ),
            ),
          );
          debugPrint('chose $choice');
        },
        child: const Text('Sort'),
      ),
    ),
  );
}
```

A full app using every feature, with the router: [example/app](https://github.com/A-Kashif108/glide/tree/main/example/app). With go_router: [example/go_router_app](https://github.com/A-Kashif108/glide/tree/main/example/go_router_app).
