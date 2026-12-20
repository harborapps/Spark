import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'course.dart';
import 'course_content.dart';
import 'ideas.dart';
import 'program.dart' show showSparkSheet;
import 'progress.dart';
import 'quiz.dart';
import 'quiz_content.dart';
import 'reset_content.dart';
import 'notebook.dart';
import 'scroll_tabs.dart';

String _dayKey(DateTime d) {
  String two(int n) => n.toString().padLeft(2, '0');
  return '${d.year}-${two(d.month)}-${two(d.day)}';
}

DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

const _fullDaysKey = 'reset_full_days';

class ResetPage extends StatefulWidget {
  const ResetPage({super.key});
  @override
  State<ResetPage> createState() => _ResetPageState();
}

class _ResetPageState extends State<ResetPage> {
  SharedPreferences? _p;
  final _rng = Random();
  int _prompt = 0;
  final _audit = List.generate(3, (_) => TextEditingController());
  String _auditDay = '';

  static const _tabs = ['Today', 'Notebook', 'Course', 'Plans', 'Test'];

  @override
  void initState() {
    super.initState();
    _prompt = _rng.nextInt(reflectionPrompts.length);
    SharedPreferences.getInstance().then((p) {
      if (!mounted) return;
      setState(() => _p = p);
      _loadAudit();
    });
  }

  @override
  void dispose() {
    for (final c in _audit) {
      c.dispose();
    }
    super.dispose();
  }

  String get _today => _dayKey(DateTime.now());

  // ---------- storage ----------

  Set<String> _set(String key) => (_p?.getStringList(key) ?? []).toSet();

  void _toggle(String key, String id, bool on) {
    final s = _set(key);
    on ? s.add(id) : s.remove(id);
    _p?.setStringList(key, s.toList());
    setState(() {});
  }

  void _toggleRoutine(String id, bool on) {
    final key = 'reset_day_$_today';
    _toggle(key, id, on);
    final full = _set(key).containsAll(dailyRoutine.map((r) => r.id));
    _toggle(_fullDaysKey, _today, full);
  }

  int get _streak {
    final full = _set(_fullDaysKey);
    var d = _dateOnly(DateTime.now());
    if (!full.contains(_dayKey(d))) d = d.subtract(const Duration(days: 1));
    var n = 0;
    while (full.contains(_dayKey(d))) {
      n++;
      d = d.subtract(const Duration(days: 1));
    }
    return n;
  }

  int get _best {
    final days = _set(_fullDaysKey)
        .map(DateTime.tryParse)
        .whereType<DateTime>()
        .toList()
      ..sort();
    var best = 0, run = 0;
    DateTime? prev;
    for (final d in days) {
      run = (prev != null && d.difference(prev).inDays == 1) ? run + 1 : 1;
      best = max(best, run);
      prev = d;
    }
    return best;
  }

  void _loadAudit() {
    _auditDay = _today;
    final raw = _p?.getString('reset_audit_$_auditDay');
    List<String> vals = ['', '', ''];
    if (raw != null) {
      try {
        vals = List<String>.from(jsonDecode(raw) as List);
      } catch (_) {}
    }
    for (var i = 0; i < 3; i++) {
      _audit[i].text = i < vals.length ? vals[i] : '';
    }
  }

  void _saveAudit() {
    if (_auditDay != _today) _auditDay = _today;
    final vals = [for (final c in _audit) c.text.trim()];
    if (vals.every((v) => v.isEmpty)) {
      _p?.remove('reset_audit_$_auditDay');
    } else {
      _p?.setString('reset_audit_$_auditDay', jsonEncode(vals));
    }
  }

  List<(String, List<String>)> _pastAudits() {
    final out = <(String, List<String>)>[];
    final keys = (_p?.getKeys() ?? {})
        .where((k) => k.startsWith('reset_audit_') && k != 'reset_audit_$_today')
        .toList()
      ..sort((a, b) => b.compareTo(a));
    for (final k in keys.take(14)) {
      try {
        out.add((k.substring(12), List<String>.from(jsonDecode(_p!.getString(k)!) as List)));
      } catch (_) {}
    }
    return out;
  }

  // ---------- building blocks ----------

  Widget _page(List<Widget> children) => Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 48),
            children: children,
          ),
        ),
      );

  Widget _heading(String text) => Padding(
        padding: const EdgeInsets.only(top: 20, bottom: 8),
        child: Text(text,
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.w700)),
      );

  Widget _note(String text) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      margin: const EdgeInsets.only(top: 8, bottom: 4),
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHigh,
        border: Border(left: BorderSide(color: scheme.primary, width: 3)),
        borderRadius: const BorderRadius.horizontal(right: Radius.circular(12)),
      ),
      child: Text(text, style: const TextStyle(fontSize: 15, height: 1.45)),
    );
  }

  Widget _card(List<Widget> children, {VoidCallback? onTap}) => Card(
        elevation: 0,
        margin: const EdgeInsets.symmetric(vertical: 6),
        color: Theme.of(context).colorScheme.surfaceContainerLow,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start, children: children),
          ),
        ),
      );

  // ---------- Today ----------

  Widget _todayTab() {
    final scheme = Theme.of(context).colorScheme;
    final done = _set('reset_day_$_today');
    final full = _set(_fullDaysKey);
    final count = dailyRoutine.where((r) => done.contains(r.id)).length;
    final now = _dateOnly(DateTime.now());
    final monday = now.subtract(Duration(days: now.weekday - 1));
    const letters = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
    final past = _pastAudits();
    return _page([
      _note(resetIntro),
      _heading('Today’s routine  ·  $count of ${dailyRoutine.length}'),
      _card([
        for (final r in dailyRoutine)
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            value: done.contains(r.id),
            onChanged: (v) => _toggleRoutine(r.id, v ?? false),
            title: Text(r.title,
                style: TextStyle(
                    decoration:
                        done.contains(r.id) ? TextDecoration.lineThrough : null)),
            subtitle: Text(r.sub),
          ),
      ]),
      _card([
        Row(
          children: [
            Icon(Icons.local_fire_department, color: scheme.primary),
            const SizedBox(width: 8),
            Text('Streak: $_streak day${_streak == 1 ? '' : 's'}',
                style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
            const Spacer(),
            Text('Best $_best', style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            for (var i = 0; i < 7; i++)
              Builder(builder: (_) {
                final d = monday.add(Duration(days: i));
                final on = full.contains(_dayKey(d));
                final isToday = d == now;
                return Column(children: [
                  Text(letters[i], style: Theme.of(context).textTheme.bodySmall),
                  const SizedBox(height: 4),
                  Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: on ? scheme.primary : null,
                      border: Border.all(
                          color: isToday ? scheme.primary : scheme.outlineVariant,
                          width: isToday ? 2 : 1),
                    ),
                    child: on
                        ? Icon(Icons.check, size: 18, color: scheme.onPrimary)
                        : null,
                  ),
                ]);
              }),
          ],
        ),
        const SizedBox(height: 10),
        Text('A day counts when all six are ticked. $neverMissTwice',
            style: TextStyle(fontSize: 13, color: scheme.onSurfaceVariant)),
      ]),
      _heading('Night audit'),
      _card([
        for (var i = 0; i < 3; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: TextField(
              controller: _audit[i],
              minLines: 1,
              maxLines: 4,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                  labelText: auditPrompts[i], border: const OutlineInputBorder()),
              onChanged: (_) => _saveAudit(),
            ),
          ),
        Text('This is not journaling. It is a win audit: fall asleep on what you did.',
            style: TextStyle(fontSize: 13, color: scheme.onSurfaceVariant)),
      ]),
      if (past.isNotEmpty)
        Theme(
          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
          child: ExpansionTile(
            tilePadding: EdgeInsets.zero,
            title: Text('Past audits (${past.length})',
                style: const TextStyle(fontWeight: FontWeight.w600)),
            children: [
              for (final (day, vals) in past)
                _card([
                  Text(day,
                      style: TextStyle(
                          color: scheme.primary, fontWeight: FontWeight.w600)),
                  for (var i = 0; i < vals.length && i < 3; i++)
                    if (vals[i].isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text('${auditPrompts[i]} ${vals[i]}'),
                      ),
                ]),
            ],
          ),
        ),
      _heading('Instead of scrolling'),
      _scrollCard(),
      const SizedBox(height: 12),
      OutlinedButton.icon(
        style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(48)),
        onPressed: () => showSparkSheet(
            context, 'A small win for today', (i) => i.kind == IdeaKind.grow),
        icon: const Icon(Icons.bolt),
        label: const Text('Spark me a small win'),
      ),
      ..._honest(),
    ]);
  }

  String _mood = scrollSwaps.keys.first;
  int _swap = 0;

  Widget _scrollCard() {
    final scheme = Theme.of(context).colorScheme;
    final list = scrollSwaps[_mood]!;
    return _card([
      const Text('Reaching for your phone? Pick how you feel and get one thing to do instead.'),
      const SizedBox(height: 10),
      Wrap(spacing: 8, runSpacing: 8, children: [
        for (final m in scrollSwaps.keys)
          ChoiceChip(
            label: Text(m),
            selected: m == _mood,
            onSelected: (_) => setState(() {
              _mood = m;
              _swap = _rng.nextInt(scrollSwaps[m]!.length);
            }),
          ),
      ]),
      const SizedBox(height: 12),
      Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
            color: scheme.primaryContainer, borderRadius: BorderRadius.circular(12)),
        child: Text(list[_swap % list.length],
            style: TextStyle(
                fontSize: 17, fontWeight: FontWeight.w600, color: scheme.onPrimaryContainer)),
      ),
      Align(
        alignment: Alignment.centerRight,
        child: TextButton.icon(
          onPressed: () => setState(() {
            var n = _rng.nextInt(list.length);
            if (list.length > 1 && n == _swap % list.length) n = (n + 1) % list.length;
            _swap = n;
          }),
          icon: const Icon(Icons.refresh),
          label: const Text('Another'),
        ),
      ),
    ]);
  }

  // ---------- Course ----------

  Widget _courseTab() {
    final done = _set(lessonsDoneKey);
    final scheme = Theme.of(context).colorScheme;
    final all = [for (final m in resetModules) ...lessonIndexes(m)];
    final finished = all.where((i) => done.contains('$i')).length;
    return _page([
      Text('The Reset Course',
          style: Theme.of(context)
              .textTheme
              .titleLarge
              ?.copyWith(fontWeight: FontWeight.w700)),
      const Padding(
        padding: EdgeInsets.symmetric(vertical: 4),
        child: Text(
            'Short lessons on discipline, resets, habits, direction and the small things people notice. Read one a day, try the action, and take each module’s quiz when you finish it.',
            style: TextStyle(fontSize: 16, height: 1.45)),
      ),
      const SizedBox(height: 8),
      LinearProgressIndicator(
          value: all.isEmpty ? 0 : finished / all.length,
          borderRadius: BorderRadius.circular(4)),
      const SizedBox(height: 4),
      Text('$finished of ${all.length} lessons done · ${resetModules.length} modules',
          style: Theme.of(context).textTheme.bodySmall),
      const SizedBox(height: 8),
      for (var mi = 0; mi < resetModules.length; mi++)
        Builder(builder: (_) {
          final m = resetModules[mi];
          final idx = lessonIndexes(m);
          final d = idx.where((i) => done.contains('$i')).length;
          final q = quizFor(m);
          final hist = q == null ? <Attempt>[] : quizHistory(_p, q.id);
          return _card([
            Row(children: [
              CircleAvatar(
                radius: 16,
                backgroundColor:
                    d == idx.length ? scheme.primary : scheme.secondaryContainer,
                child: d == idx.length
                    ? Icon(Icons.check, size: 18, color: scheme.onPrimary)
                    : Text('${mi + 1}',
                        style: TextStyle(color: scheme.onSecondaryContainer)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(m.title,
                    style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
              ),
              const Icon(Icons.chevron_right),
            ]),
            const SizedBox(height: 6),
            Text(m.blurb),
            const SizedBox(height: 6),
            Text(
                '$d/${idx.length} lessons${hist.isEmpty ? '' : ' · quiz best ${_p?.getInt(quizBestKey(q!.id)) ?? hist.last.score}/${q!.questions.length}'}',
                style: Theme.of(context).textTheme.bodySmall),
          ], onTap: () => openModule(context, m, onDone: () => setState(() {})));
        }),
    ]);
  }

  // ---------- Plans ----------

  Widget _plansTab() {
    final scheme = Theme.of(context).colorScheme;
    return _page([
      const Padding(
        padding: EdgeInsets.symmetric(vertical: 4),
        child: Text(
            'Step-by-step resets. Open one, tick steps as you go, and reset it when you want to run it again.',
            style: TextStyle(fontSize: 16, height: 1.45)),
      ),
      for (final plan in resetPlans)
        Builder(builder: (_) {
          final total = plan.sections.fold<int>(0, (a, s) => a + s.steps.length);
          final d = _set('reset_plan_${plan.id}').length;
          return _card([
            Row(children: [
              Expanded(
                child: Text(plan.title,
                    style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
              ),
              Text('$d/$total',
                  style: TextStyle(color: scheme.primary, fontWeight: FontWeight.w600)),
              const Icon(Icons.chevron_right),
            ]),
            const SizedBox(height: 4),
            Text(plan.blurb),
            const SizedBox(height: 8),
            LinearProgressIndicator(
                value: total == 0 ? 0 : d / total,
                borderRadius: BorderRadius.circular(4)),
          ], onTap: () async {
            await Navigator.of(context).push(MaterialPageRoute(
                builder: (_) => PlanPage(plan: plan, prefs: _p!)));
            setState(() {});
          });
        }),
    ]);
  }

  // ---------- Check-ups ----------

  Widget _energyCard() {
    final energy = _p?.getStringList('reset_energy_hist') ?? [];
    final line = energy.isEmpty
        ? '${energyCheck.length} questions · not taken yet'
        : 'Last: ${energy.last.split('|')[1]} of ${energyCheck.length} signs · ${energy.length} check${energy.length == 1 ? '' : 's'}';
    return _card([
      const Text('Energy check',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
      const SizedBox(height: 4),
      const Text(
          'Seven signs that you might be running on empty rather than being lazy. Lower is better.'),
      const SizedBox(height: 6),
      Text(line, style: Theme.of(context).textTheme.bodySmall),
      const SizedBox(height: 8),
      FilledButton.tonalIcon(
        onPressed: () async {
          await Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => _EnergyCheckPage(prefs: _p!)));
          setState(() {});
        },
        icon: const Icon(Icons.battery_charging_full),
        label: Text(energy.isEmpty ? 'Take the energy check' : 'Take it again'),
      ),
    ]);
  }

  List<Widget> _honest() {
    final scheme = Theme.of(context).colorScheme;
    return [
      _heading('Honest question'),
      _card([
        Text(reflectionPrompts[_prompt],
            style: Theme.of(context)
                .textTheme
                .titleLarge
                ?.copyWith(height: 1.35, color: scheme.onSurface)),
        const SizedBox(height: 12),
        Row(children: [
          TextButton.icon(
            onPressed: () {
              Clipboard.setData(ClipboardData(text: reflectionPrompts[_prompt]));
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(const SnackBar(content: Text('Copied')));
            },
            icon: const Icon(Icons.copy),
            label: const Text('Copy'),
          ),
          const Spacer(),
          FilledButton.icon(
            onPressed: () => setState(() {
              var n = _prompt;
              while (n == _prompt && reflectionPrompts.length > 1) {
                n = _rng.nextInt(reflectionPrompts.length);
              }
              _prompt = n;
            }),
            icon: const Icon(Icons.shuffle),
            label: const Text('Another'),
          ),
        ]),
      ]),
      Text('Read slowly and answer honestly, on paper or in your notes.',
          style: TextStyle(fontSize: 13, color: scheme.onSurfaceVariant)),
    ];
  }

  // ---------- Quiz ----------

  Widget _quizTab() {
    final scheme = Theme.of(context).colorScheme;
    final sets = quizSets.where((q) => q.id.startsWith('r_') && !q.id.startsWith('rp_')).toList();
    return _page([
      ...selfCheckBlock(context, 'Reset', _p!, () => setState(() {}),
          extra: [_energyCard()]),
      const Padding(
        padding: EdgeInsets.symmetric(vertical: 4),
        child: Text(
            'One quiz per Reset module. Four answers per question, once a day, and every score is saved so you can compare.',
            style: TextStyle(fontSize: 16, height: 1.45)),
      ),
      for (final q in sets)
        Builder(builder: (_) {
          final hist = quizHistory(_p, q.id);
          final n = q.questions.length;
          final today = takenToday(_p, q.id);
          final line = hist.isEmpty
              ? '$n questions · not taken yet'
              : 'Last ${hist.last.score}/$n · best ${_p?.getInt(quizBestKey(q.id)) ?? hist.last.score}/$n · ${hist.length} attempt${hist.length == 1 ? '' : 's'}';
          return _card([
            Text(q.title,
                style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
            const SizedBox(height: 4),
            Text(line, style: TextStyle(color: scheme.onSurfaceVariant)),
            const SizedBox(height: 8),
            FilledButton.tonalIcon(
              onPressed: today
                  ? null
                  : () => openQuiz(context, q, onDone: () => setState(() {})),
              icon: Icon(today ? Icons.lock_clock : Icons.quiz_outlined),
              label: Text(today
                  ? 'Done today · retake tomorrow'
                  : hist.isEmpty
                      ? 'Take quiz'
                      : 'Retake quiz'),
            ),
          ]);
        }),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    if (_p != null && _auditDay.isNotEmpty && _auditDay != _today) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) setState(_loadAudit);
      });
    }
    return DefaultTabController(
      length: _tabs.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Reset'),
          actions: [progressAction(context, onReturn: () => setState(() {}))],
          bottom: const FolderTabBar(tabs: _tabs),
        ),
        body: _p == null
            ? const Center(child: CircularProgressIndicator())
            : TabBarView(children: [
                _todayTab(),
                NotebookTab(prefs: _p!),
                _courseTab(),
                _plansTab(),
                _quizTab(),
              ]),
      ),
    );
  }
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

/// A 1–5 rating check with saved history (used by Reset and Repair).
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

// ---------- Energy check ----------

class _EnergyCheckPage extends StatefulWidget {
  final SharedPreferences prefs;
  const _EnergyCheckPage({required this.prefs});
  @override
  State<_EnergyCheckPage> createState() => _EnergyCheckPageState();
}

class _EnergyCheckPageState extends State<_EnergyCheckPage> {
  final _yes = List<bool>.filled(energyCheck.length, false);
  bool _saved = false;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final count = _yes.where((y) => y).length;
    return Scaffold(
      appBar: AppBar(title: const Text('Energy check')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 48),
            children: [
              const Text('Switch on each one that has been true for you lately.',
                  style: TextStyle(fontSize: 16, height: 1.45)),
              const SizedBox(height: 8),
              for (var i = 0; i < energyCheck.length; i++)
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(energyCheck[i]),
                  value: _yes[i],
                  onChanged: _saved ? null : (v) => setState(() => _yes[i] = v),
                ),
              const SizedBox(height: 16),
              if (!_saved)
                FilledButton(
                  style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
                  onPressed: () {
                    final hist = widget.prefs.getStringList('reset_energy_hist') ?? [];
                    hist.add('${DateTime.now().toIso8601String()}|$count');
                    widget.prefs.setStringList('reset_energy_hist', hist);
                    setState(() => _saved = true);
                  },
                  child: const Text('See my result'),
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
                        Text('$count of ${energyCheck.length} signs',
                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: scheme.onPrimaryContainer)),
                        const SizedBox(height: 8),
                        Text(energyResult(count),
                            style: TextStyle(color: scheme.onPrimaryContainer, height: 1.4)),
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
