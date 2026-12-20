// People > Learn: "Rank it" tier games and the dating terms glossary.
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'program_content.dart';

String tierBestKey(String id) => 'tier_best_$id';

/// Cards for the Learn tab.
List<Widget> peopleToolCards(BuildContext context, SharedPreferences prefs, VoidCallback refresh) {
  final scheme = Theme.of(context).colorScheme;
  Widget card(IconData icon, String title, String sub, VoidCallback onTap) => Card(
        elevation: 0,
        margin: const EdgeInsets.symmetric(vertical: 6),
        color: scheme.surfaceContainerLow,
        child: ListTile(
          leading: Icon(icon, color: scheme.primary),
          title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
          subtitle: Text(sub),
          trailing: const Icon(Icons.chevron_right),
          onTap: onTap,
        ),
      );
  return [
    for (final s in tierSets)
      card(Icons.leaderboard_outlined, s.title, () {
        final best = prefs.getInt(tierBestKey(s.id));
        return best == null
            ? '${s.items.length} to sort · not played yet'
            : '${s.items.length} to sort · best $best/${s.items.length}';
      }(), () async {
        await Navigator.of(context)
            .push(MaterialPageRoute(builder: (_) => TierGamePage(set: s, prefs: prefs)));
        refresh();
      }),
    card(Icons.menu_book_outlined, 'Dating terms', 'Plain meanings for the words people use',
        () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const GlossaryPage()))),
  ];
}

class TierGamePage extends StatefulWidget {
  final TierSet set;
  final SharedPreferences prefs;
  const TierGamePage({super.key, required this.set, required this.prefs});
  @override
  State<TierGamePage> createState() => _TierGamePageState();
}

class _TierGamePageState extends State<TierGamePage> {
  late List<TierItem> _order;
  int _i = 0;
  int _score = 0;
  int? _picked;

  @override
  void initState() {
    super.initState();
    _reset();
  }

  void _reset() {
    _order = [...widget.set.items]..shuffle();
    _i = 0;
    _score = 0;
    _picked = null;
  }

  void _pick(int t) {
    if (_picked != null) return;
    setState(() {
      _picked = t;
      if (t == _order[_i].tier) _score++;
    });
  }

  void _next() {
    setState(() {
      _i++;
      _picked = null;
      if (_i >= _order.length) {
        final key = tierBestKey(widget.set.id);
        final best = widget.prefs.getInt(key) ?? 0;
        if (_score > best) widget.prefs.setInt(key, _score);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final s = widget.set;
    final done = _i >= _order.length;
    return Scaffold(
      appBar: AppBar(
        title: Text(s.title),
        actions: [
          IconButton(
            tooltip: 'See the full list',
            icon: const Icon(Icons.list_alt),
            onPressed: () => Navigator.of(context)
                .push(MaterialPageRoute(builder: (_) => TierListPage(set: s))),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: done ? _summary(scheme) : _question(scheme),
        ),
      ),
    );
  }

  Widget _summary(ColorScheme scheme) {
    final s = widget.set;
    final best = widget.prefs.getInt(tierBestKey(s.id)) ?? _score;
    return ListView(padding: const EdgeInsets.all(24), children: [
      const SizedBox(height: 24),
      Icon(Icons.emoji_events_outlined, size: 56, color: scheme.primary),
      const SizedBox(height: 12),
      Text('$_score of ${_order.length}',
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w800)),
      Text('Best: $best', textAlign: TextAlign.center),
      const SizedBox(height: 24),
      FilledButton(
        style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
        onPressed: () => setState(_reset),
        child: const Text('Play again'),
      ),
      const SizedBox(height: 8),
      OutlinedButton(
        style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(52)),
        onPressed: () => Navigator.of(context)
            .push(MaterialPageRoute(builder: (_) => TierListPage(set: s))),
        child: const Text('See the full list'),
      ),
    ]);
  }

  Widget _question(ColorScheme scheme) {
    final s = widget.set;
    final item = _order[_i];
    return ListView(padding: const EdgeInsets.fromLTRB(16, 12, 16, 48), children: [
      Text(s.blurb, style: TextStyle(color: scheme.onSurfaceVariant)),
      const SizedBox(height: 12),
      LinearProgressIndicator(value: _i / _order.length, borderRadius: BorderRadius.circular(4)),
      const SizedBox(height: 4),
      Text('${_i + 1} of ${_order.length} · score $_score',
          style: Theme.of(context).textTheme.bodySmall),
      const SizedBox(height: 16),
      Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
            color: scheme.primaryContainer, borderRadius: BorderRadius.circular(16)),
        child: Text(item.text,
            style: TextStyle(
                fontSize: 19, fontWeight: FontWeight.w700, color: scheme.onPrimaryContainer)),
      ),
      const SizedBox(height: 16),
      for (var t = 0; t < s.tiers.length; t++)
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Builder(builder: (_) {
            Color? bg;
            Color? fg;
            if (_picked != null) {
              if (t == item.tier) {
                bg = scheme.primary;
                fg = scheme.onPrimary;
              } else if (t == _picked) {
                bg = scheme.errorContainer;
                fg = scheme.onErrorContainer;
              }
            }
            return OutlinedButton(
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(52),
                backgroundColor: bg,
                foregroundColor: fg,
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              ),
              onPressed: () => _pick(t),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(s.tiers[t], style: const TextStyle(fontWeight: FontWeight.w700)),
                Text(s.tierNotes[t], style: const TextStyle(fontSize: 13)),
              ]),
            );
          }),
        ),
      if (_picked != null) ...[
        const SizedBox(height: 8),
        Text(_picked == item.tier ? 'Right.' : 'It’s ${s.tiers[item.tier]}.',
            style: TextStyle(
                fontWeight: FontWeight.w800,
                color: _picked == item.tier ? scheme.primary : scheme.error)),
        const SizedBox(height: 4),
        Text(item.why, style: const TextStyle(fontSize: 16, height: 1.4)),
        const SizedBox(height: 16),
        FilledButton(
          style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
          onPressed: _next,
          child: Text(_i + 1 == _order.length ? 'See score' : 'Next'),
        ),
      ],
    ]);
  }
}

class TierListPage extends StatelessWidget {
  final TierSet set;
  const TierListPage({super.key, required this.set});
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: Text(set.title)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: ListView(padding: const EdgeInsets.fromLTRB(16, 12, 16, 48), children: [
            for (var t = 0; t < set.tiers.length; t++) ...[
              Padding(
                padding: const EdgeInsets.only(top: 16, bottom: 4),
                child: Text(set.tiers[t],
                    style: TextStyle(
                        fontSize: 18, fontWeight: FontWeight.w800, color: scheme.primary)),
              ),
              Text(set.tierNotes[t], style: TextStyle(color: scheme.onSurfaceVariant)),
              for (final item in set.items.where((i) => i.tier == t))
                Card(
                  elevation: 0,
                  margin: const EdgeInsets.only(top: 8),
                  color: scheme.surfaceContainerLow,
                  child: ListTile(
                    title: Text(item.text, style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text(item.why),
                  ),
                ),
            ],
          ]),
        ),
      ),
    );
  }
}

class GlossaryPage extends StatelessWidget {
  const GlossaryPage({super.key});
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Dating terms')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 48),
            itemCount: datingTerms.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (_, i) => ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(datingTerms[i][0],
                  style: TextStyle(fontWeight: FontWeight.w700, color: scheme.primary)),
              subtitle: Text(datingTerms[i][1]),
            ),
          ),
        ),
      ),
    );
  }
}
