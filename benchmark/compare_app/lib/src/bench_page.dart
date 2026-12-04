import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

/// Called after the frame in which a bench page first appears, and when
/// one is disposed: how the harness knows navigation has landed.
void Function(int index, int id)? onPageShown;
void Function(int index, int id)? onPageGone;

/// Whether bench pages are a single text instead of a list of cards, so
/// a navigation's cost is mostly the router's.
bool lightPages = false;

/// Builds of bench pages by id, to see which navigations rebuild pages
/// they don't change.
final Map<int, int> buildsById = {};

/// Every bench page build.
int pageBuilds = 0;

/// When set, a new page reports how far its route's animation had moved
/// on its first moving frame, in milliseconds of the transition: one frame
/// period if the motion starts smoothly, more if the first frame's build
/// was skipped over.
void Function(double ms)? onFirstStep;

/// Started at a push; a page's first moving frame reports how long after
/// it came ([onFirstMotion]).
final Stopwatch pushClock = Stopwatch();

/// Milliseconds from the push to the page's first moving frame.
void Function(double ms)? onFirstMotion;

/// When set, a new page also reports its first frames as `stamp:ms`
/// pairs: the frame's vsync time and how far the transition had got.
void Function(String frames)? onFrameTrace;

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

  bool _sampling = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final void Function(double)? report = onFirstStep;
    if (report == null || _sampling) return;
    _sampling = true;
    final ModalRoute<Object?>? route = ModalRoute.of(context);
    final Animation<double>? animation = route?.animation;
    if (route == null || animation == null) return;
    final double ms = route.transitionDuration.inMicroseconds / 1000;
    int frames = 0;
    final List<String> trace = [];
    void sample(Duration _) {
      if (!mounted || frames++ > 30) return;
      final double t = animation.value;
      if (onFrameTrace != null && trace.length < 8) {
        final Duration stamp =
            SchedulerBinding.instance.currentSystemFrameTimeStamp;
        trace.add(
          '${(stamp.inMicroseconds / 1000).toStringAsFixed(1)}:${(t * ms).toStringAsFixed(1)}',
        );
        if (trace.length == 8 || t >= 1) onFrameTrace!(trace.join(' '));
      }
      if (t > 0 && t < 1 && onFrameTrace == null) {
        report(t * ms);
        onFirstMotion?.call(pushClock.elapsedMicroseconds / 1000);
        return;
      }
      if (t > 0 && t < 1 && trace.length == 1) report(t * ms);
      WidgetsBinding.instance.addPostFrameCallback(sample);
    }

    WidgetsBinding.instance.addPostFrameCallback(sample);
  }

  @override
  void dispose() {
    onPageGone?.call(widget.index, widget.id);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    pageBuilds++;
    buildsById.update(widget.id, (n) => n + 1, ifAbsent: () => 1);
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
