import 'package:flutter/material.dart';

/// Called after the frame in which a bench page first appears, and when
/// one is disposed: how the harness knows navigation has landed.
void Function(int index, int id)? onPageShown;
void Function(int index, int id)? onPageGone;

/// Whether bench pages are a single text instead of a list of cards, so
/// a navigation's cost is mostly the router's.
bool lightPages = false;

/// Called after the frame in which the home page first appears.
void Function()? onHomeShown;

/// The start page.
class BenchHome extends StatefulWidget {
  const BenchHome({super.key});

  @override
  State<BenchHome> createState() => _BenchHomeState();
}

class _BenchHomeState extends State<BenchHome> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => onHomeShown?.call());
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Compare')),
    body: const Center(child: Text('Running...')),
  );
}

/// The same moderately heavy page for every route and router: an app bar
/// and a list of cards.
class BenchPage extends StatefulWidget {
  const BenchPage({required this.index, required this.id, super.key});

  final int index;
  final int id;

  @override
  State<BenchPage> createState() => _BenchPageState();
}

class _BenchPageState extends State<BenchPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => onPageShown?.call(widget.index, widget.id),
    );
  }

  @override
  void dispose() {
    onPageGone?.call(widget.index, widget.id);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (lightPages) {
      return ColoredBox(
        color: const Color(0xFFF4F4FA),
        child: Center(child: Text('${widget.index} · ${widget.id}')),
      );
    }
    final ColorScheme colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: Text('Route ${widget.index} · ${widget.id}')),
      body: ListView.builder(
        itemCount: 40,
        itemBuilder: (context, i) => Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: colors.primaryContainer,
              child: Text('$i'),
            ),
            title: Text('Item $i of route ${widget.index}'),
            subtitle: const Text('The same page for every router'),
            trailing: const Icon(Icons.chevron_right),
          ),
        ),
      ),
    );
  }
}
