// Step-by-step plans (used by Repair) and the 1-5 rating check page.
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PlanSection {
  final String heading;
  final List<String> steps;
  const PlanSection(this.heading, this.steps);
}

class ResetPlan {
  final String id;
  final String title;
  final String blurb;
  final List<PlanSection> sections;
  const ResetPlan(this.id, this.title, this.blurb, this.sections);
}

// ---------- Plan page ----------

class PlanPage extends StatefulWidget {
  final ResetPlan plan;
  final SharedPreferences prefs;
  const PlanPage({super.key, required this.plan, required this.prefs});
  @override
  State<PlanPage> createState() => _PlanPageState();
}

class _PlanPageState extends State<PlanPage> {
  String get _key => 'reset_plan_${widget.plan.id}';
  Set<String> get _done => (widget.prefs.getStringList(_key) ?? []).toSet();

  void _toggle(String id, bool on) {
    final s = _done;
    on ? s.add(id) : s.remove(id);
    widget.prefs.setStringList(_key, s.toList());
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final plan = widget.plan;
    final done = _done;
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: Text(plan.title),
        actions: [
          TextButton(
            onPressed: done.isEmpty
                ? null
                : () {
                    widget.prefs.remove(_key);
                    setState(() {});
                    ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Plan reset. Fresh start.')));
                  },
            child: const Text('Reset'),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 48),
            children: [
              Text(plan.blurb, style: const TextStyle(fontSize: 16, height: 1.45)),
              for (var si = 0; si < plan.sections.length; si++) ...[
                Padding(
                  padding: const EdgeInsets.only(top: 20, bottom: 4),
                  child: Text(plan.sections[si].heading,
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: scheme.primary)),
                ),
                for (var i = 0; i < plan.sections[si].steps.length; i++)
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    controlAffinity: ListTileControlAffinity.leading,
                    value: done.contains('${si}_$i'),
                    onChanged: (v) => _toggle('${si}_$i', v ?? false),
                    title: Text(plan.sections[si].steps[i],
                        style: TextStyle(
                            decoration: done.contains('${si}_$i')
                                ? TextDecoration.lineThrough
                                : null,
                            color: done.contains('${si}_$i')
                                ? scheme.onSurfaceVariant
                                : null)),
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

// ---------- Life check ----------

/// A 1–5 rating check with saved history .
class RatingCheckPage extends StatefulWidget {
  final SharedPreferences prefs;
  final String title;
  final String intro;
  final List<List<String>> items; // [name, description]
  final Map<String, String> tips;
  final String histKey;
  const RatingCheckPage(
      {super.key,
      required this.prefs,
      required this.title,
      required this.intro,
      required this.items,
      required this.tips,
      required this.histKey});
  @override
  State<RatingCheckPage> createState() => _RatingCheckPageState();
}

class _RatingCheckPageState extends State<RatingCheckPage> {
  late final _scores = List<int?>.filled(widget.items.length, null);
  List<List<String>> get lifeCheck => widget.items;
  Map<String, String> get lifeCheckTips => widget.tips;
  bool _saved = false;
  int? _prevTotal;

  void _save() {
    final total = _scores.fold<int>(0, (a, b) => a + (b ?? 0));
    final hist = widget.prefs.getStringList(widget.histKey) ?? [];
    if (hist.isNotEmpty) _prevTotal = int.tryParse(hist.last.split('|')[1]);
    hist.add(
        '${DateTime.now().toIso8601String()}|$total|${lifeCheck.length * 5}|${_scores.map((x) => x ?? 0).join(',')}');
    widget.prefs.setStringList(widget.histKey, hist);
    setState(() => _saved = true);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final complete = _scores.every((s) => s != null);
    final total = _scores.fold<int>(0, (a, b) => a + (b ?? 0));
    final order = [for (var i = 0; i < lifeCheck.length; i++) i]
      ..sort((a, b) => (_scores[a] ?? 9).compareTo(_scores[b] ?? 9));
    final lowest = order.take(2).toList();
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 48),
            children: [
              Text(widget.intro,
                  style: const TextStyle(fontSize: 16, height: 1.45)),
              for (var i = 0; i < lifeCheck.length; i++)
                Padding(
                  padding: const EdgeInsets.only(top: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(lifeCheck[i][0],
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                      Text(lifeCheck[i][1],
                          style: TextStyle(color: scheme.onSurfaceVariant)),
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 8,
                        children: [
                          for (var v = 1; v <= 5; v++)
                            ChoiceChip(
                              label: Text('$v'),
                              selected: _scores[i] == v,
                              onSelected: _saved
                                  ? null
                                  : (_) => setState(() => _scores[i] = v),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 24),
              if (!_saved)
                FilledButton(
                  style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
                  onPressed: complete ? _save : null,
                  child: Text(complete
                      ? 'Save my score'
                      : 'Rate all ${lifeCheck.length} areas to finish'),
                )
              else
                Card(
                  elevation: 0,
                  color: scheme.primaryContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('$total / ${lifeCheck.length * 5}',
                            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: scheme.onPrimaryContainer)),
                        if (_prevTotal != null)
                          Text(
                              total == _prevTotal
                                  ? 'Same as last time.'
                                  : '${total > _prevTotal! ? 'Up' : 'Down'} ${(total - _prevTotal!).abs()} since last time.',
                              style: TextStyle(
                                  color: scheme.onPrimaryContainer,
                                  fontWeight: FontWeight.w600)),
                        const SizedBox(height: 8),
                        Text('Start with your two lowest:',
                            style: TextStyle(color: scheme.onPrimaryContainer)),
                        for (final i in lowest)
                          Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Text(
                                '• ${lifeCheck[i][0]} (${_scores[i]}): ${lifeCheckTips[lifeCheck[i][0]]}',
                                style: TextStyle(color: scheme.onPrimaryContainer)),
                          ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

