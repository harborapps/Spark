import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'ideas.dart';
import 'other_apps.dart';
import 'program.dart';
import 'progress.dart';
import 'repair.dart';
import 'speak.dart';
import 'scroll_tabs.dart';
import 'splash.dart';

void main() => runApp(const SparkApp());

class SparkApp extends StatelessWidget {
  const SparkApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFFFF8A00);
    return MaterialApp(
      title: 'Spark',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: seed, useMaterial3: true),
      darkTheme: ThemeData(
          colorSchemeSeed: seed, brightness: Brightness.dark, useMaterial3: true),
      home: const Root(),
    );
  }
}

/// Shows the app with the start-up animation on top until it finishes.
class Root extends StatefulWidget {
  const Root({super.key});
  @override
  State<Root> createState() => _RootState();
}

class _RootState extends State<Root> {
  bool? _showSplash; // null until the setting is loaded

  @override
  void initState() {
    super.initState();
    SharedPreferences.getInstance().then((p) {
      if (mounted) setState(() => _showSplash = p.getBool('splash') ?? true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const MainNav(),
        if (_showSplash != false)
          Positioned.fill(
            child: SplashOverlay(
              play: _showSplash == true,
              onDone: () => setState(() => _showSplash = false),
            ),
          ),
      ],
    );
  }
}

/// Bottom navigation: random Ideas, the People program, Repair and Speak.
class MainNav extends StatefulWidget {
  const MainNav({super.key});
  @override
  State<MainNav> createState() => _MainNavState();
}

class _MainNavState extends State<MainNav> {
  int _index = 0;

  @override
  void initState() {
    super.initState();
    SharedPreferences.getInstance().then((p) {
      final i = (p.getInt('nav2') ?? 0).clamp(0, 3);
      if (mounted && i != _index) setState(() => _index = i);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: const [HomePage(), ProgramPage(), RepairPage(), SpeakPage()],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) {
          setState(() => _index = i);
          SharedPreferences.getInstance().then((p) => p.setInt('nav2', i));
        },
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.bolt_outlined),
              selectedIcon: Icon(Icons.bolt),
              label: 'Ideas'),
          NavigationDestination(
              icon: Icon(Icons.flag_outlined),
              selectedIcon: Icon(Icons.flag),
              label: 'People'),
          NavigationDestination(
              icon: Icon(Icons.healing_outlined),
              selectedIcon: Icon(Icons.healing),
              label: 'Repair'),
          NavigationDestination(
              icon: Icon(Icons.record_voice_over_outlined),
              selectedIcon: Icon(Icons.record_voice_over),
              label: 'Speak'),
        ],
      ),
    );
  }
}

enum Mode { surprise, hook, grow, create }

const modeLabels = {
  Mode.surprise: 'Surprise me',
  Mode.hook: 'Hooks',
  Mode.grow: 'Grow',
  Mode.create: 'Create',
};

const kindLabels = {
  IdeaKind.hook: 'Open-loop hook',
  IdeaKind.grow: 'Self-improvement',
  IdeaKind.create: 'Creative prompt',
};

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _rng = Random();
  final _byId = {for (final i in allIdeas) i.id: i};
  SharedPreferences? _prefs;

  final _modeScroll = ScrollController();
  final _filterScroll = ScrollController();
  Mode _mode = Mode.surprise;
  String _filter = 'All'; // life area or prompt type
  Idea? _current;
  Set<String> _favs = {};

  @override
  void initState() {
    super.initState();
    SharedPreferences.getInstance().then((p) {
      setState(() {
        _prefs = p;
        _favs = (p.getStringList('favs') ?? []).toSet();
      });
      _next();
    });
  }

  String get _deckKey => 'used_${_mode.name}_$_filter';

  List<Idea> get _pool => allIdeas.where((i) {
        switch (_mode) {
          case Mode.surprise:
            return true;
          case Mode.hook:
            return i.kind == IdeaKind.hook;
          case Mode.grow:
            return i.kind == IdeaKind.grow && (_filter == 'All' || i.tag == _filter);
          case Mode.create:
            return i.kind == IdeaKind.create && (_filter == 'All' || i.tag == _filter);
        }
      }).toList();

  Set<String> get _used => (_prefs?.getStringList(_deckKey) ?? []).toSet();

  int get _left {
    final used = _used;
    return _pool.where((i) => !used.contains(i.id)).length;
  }

  /// Picks a random idea that hasn't been shown in this deck yet.
  /// When every idea has been shown, the deck starts over.
  void _next() {
    final pool = _pool;
    var used = _used;
    var fresh = pool.where((i) => !used.contains(i.id)).toList();
    var restarted = false;
    if (fresh.isEmpty) {
      used = {};
      fresh = pool.where((i) => i.id != _current?.id).toList();
      if (fresh.isEmpty) fresh = pool;
      restarted = true;
    }
    final pick = fresh[_rng.nextInt(fresh.length)];
    used.add(pick.id);
    _prefs?.setStringList(_deckKey, used.toList());
    setState(() => _current = pick);
    if (restarted && _prefs != null) {
      _toast("You've seen every idea in this set. Starting over.");
    }
  }

  void _toast(String msg) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(msg)));
  }

  void _toggleFav(Idea idea) {
    setState(() {
      _favs.contains(idea.id) ? _favs.remove(idea.id) : _favs.add(idea.id);
    });
    _prefs?.setStringList('favs', _favs.toList());
  }

  void _copy(Idea idea) {
    Clipboard.setData(ClipboardData(text: idea.text));
    _toast('Copied');
  }

  void _setMode(Mode m) {
    setState(() {
      _mode = m;
      _filter = 'All';
    });
    _next();
  }

  void _setFilter(String f) {
    setState(() => _filter = f);
    _next();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final idea = _current;
    final filters = _mode == Mode.grow
        ? growAreas
        : _mode == Mode.create
            ? createTypes
            : const <String>[];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Spark'),
        actions: [
          IconButton(
            tooltip: 'Saved ideas',
            icon: Badge(
              isLabelVisible: _favs.isNotEmpty,
              label: Text('${_favs.length}'),
              child: const Icon(Icons.star_outline),
            ),
            onPressed: _openFavs,
          ),
          progressAction(context),
          IconButton(
            tooltip: 'About',
            icon: const Icon(Icons.info_outline),
            onPressed: _about,
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ArrowScroller(
                    controller: _modeScroll,
                    child: SingleChildScrollView(
                    controller: _modeScroll,
                    scrollDirection: Axis.horizontal,
                    child: SegmentedButton<Mode>(
                      showSelectedIcon: false,
                      segments: [
                        for (final m in Mode.values)
                          ButtonSegment(value: m, label: Text(modeLabels[m]!)),
                      ],
                      selected: {_mode},
                      onSelectionChanged: (s) => _setMode(s.first),
                    ),
                  ),
                  ),
                  if (filters.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 40,
                      child: ArrowScroller(
                        controller: _filterScroll,
                        child: ListView(
                        controller: _filterScroll,
                        scrollDirection: Axis.horizontal,
                        children: [
                          for (final f in ['All', ...filters])
                            Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: ChoiceChip(
                                label: Text(f),
                                selected: _filter == f,
                                onSelected: (_) => _setFilter(f),
                              ),
                            ),
                        ],
                      ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 16),
                  Expanded(
                    child: idea == null
                        ? const Center(child: CircularProgressIndicator())
                        : GestureDetector(
                            onTap: _next,
                            child: AnimatedSwitcher(
                              duration: const Duration(milliseconds: 250),
                              child: SizedBox.expand(
                                key: ValueKey(idea.id),
                                child: Card(
                                margin: EdgeInsets.zero,
                                elevation: 0,
                                color: scheme.primaryContainer,
                                child: Padding(
                                  padding: const EdgeInsets.all(24),
                                  child: Column(
                                    children: [
                                      Align(
                                        alignment: Alignment.centerLeft,
                                        child: Text(
                                          idea.tag.isEmpty
                                              ? kindLabels[idea.kind]!
                                              : '${kindLabels[idea.kind]} · ${idea.tag}',
                                          style: TextStyle(
                                              color: scheme.onPrimaryContainer,
                                              fontWeight: FontWeight.w600),
                                        ),
                                      ),
                                      Expanded(
                                        child: Center(
                                          child: SingleChildScrollView(
                                            child: Text(
                                              idea.text,
                                              textAlign: TextAlign.center,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .headlineSmall
                                                  ?.copyWith(
                                                      color: scheme.onPrimaryContainer,
                                                      height: 1.35),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.end,
                                        children: [
                                          IconButton(
                                            tooltip: 'Copy',
                                            icon: const Icon(Icons.copy),
                                            onPressed: () => _copy(idea),
                                          ),
                                          IconButton(
                                            tooltip: 'Save',
                                            icon: Icon(_favs.contains(idea.id)
                                                ? Icons.star
                                                : Icons.star_outline),
                                            onPressed: () => _toggleFav(idea),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              ),
                            ),
                          ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '$_left of ${_pool.length} left before this set repeats',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 8),
                  FilledButton.icon(
                    style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(56)),
                    onPressed: _prefs == null ? null : _next,
                    icon: const Icon(Icons.shuffle),
                    label: const Text('New idea', style: TextStyle(fontSize: 18)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _openFavs() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) {
          final items = _favs.map((id) => _byId[id]).whereType<Idea>().toList();
          return SizedBox(
            height: MediaQuery.of(ctx).size.height * 0.75,
            child: items.isEmpty
                ? const Center(
                    child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Text('Tap the star on an idea to save it here.',
                        textAlign: TextAlign.center),
                  ))
                : ListView(
                    children: [
                      for (final i in items)
                        ListTile(
                          title: Text(i.text),
                          subtitle: Text(i.tag.isEmpty
                              ? kindLabels[i.kind]!
                              : '${kindLabels[i.kind]} · ${i.tag}'),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.copy),
                                onPressed: () => _copy(i),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete_outline),
                                onPressed: () {
                                  _toggleFav(i);
                                  setSheet(() {});
                                },
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
          );
        },
      ),
    );
  }

  void _about() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Spark'),
        content: SingleChildScrollView(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(
          'Four sections, each in the bar at the bottom:\n\n'
          '• Ideas: random hooks, small self-improvement actions and creative prompts. Ideas never repeat until you have seen the whole set.\n'
          '• People: a 12-week plan for a social life worth joining, plus a course.\n'
          '• Repair: scripts, steps and a course for repairing relationships.\n'
          '• Speak: drills, timed talks and a course for speaking clearly.\n\n'
          'Each section ends with a Test tab: honest self-checks and quizzes. Tap the chart icon at the top to see your progress over time.\n\n'
          'Self-improvement tools (daily routines, reset plans, the 90-day program and journaling) live in our app Shell. Find it under Try our other apps.\n\n'
          'Everything stays on this device. No account, no tracking.\n\n'
          '${allIdeas.length} ideas in total.',
        ),
            const OtherAppsSection(currentId: 'spark'),
            StatefulBuilder(
              builder: (ctx, setD) => SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Start-up animation'),
                value: _prefs?.getBool('splash') ?? true,
                onChanged: (v) {
                  _prefs?.setBool('splash', v);
                  setD(() {});
                },
              ),
            ),
          ]),
        ),
        actions: [
          TextButton(
            onPressed: () async {
              for (final k in _prefs!.getKeys().where((k) => k.startsWith('used_'))) {
                await _prefs!.remove(k);
              }
              if (ctx.mounted) Navigator.pop(ctx);
              setState(() {});
              _toast('All sets reset');
            },
            child: const Text('Reset seen ideas'),
          ),
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text('Close')),
        ],
      ),
    );
  }
}
