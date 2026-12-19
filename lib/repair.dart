import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'course.dart';
import 'course_content.dart';
import 'progress.dart';
import 'quiz.dart';
import 'quiz_content.dart';
import 'repair_content.dart';
import 'reset.dart' show PlanPage;
import 'reset_content.dart' show ResetPlan;
import 'scroll_tabs.dart';
import 'steady.dart';

const _milestoneKey = 'repair_milestones';
const _triggerKey = 'repair_triggers';
const _cycleKey = 'repair_cycle_map';
const _styleKey = 'repair_style_hist';

class RepairPage extends StatefulWidget {
  const RepairPage({super.key});
  @override
  State<RepairPage> createState() => _RepairPageState();
}

class _RepairPageState extends State<RepairPage> {
  SharedPreferences? _p;
  final _rng = Random();
  String _group = 'All';
  int _idea = 0;
  int _me = 5;
  int _them = 5;

  static const _tabs = [
    'Course',
    'Scripts',
    'Steps',
    'Reconnect',
    'Trust',
    'Steady',
    'Test',
  ];

  @override
  void initState() {
    super.initState();
    _idea = _rng.nextInt(reconnectIdeas.length);
    SharedPreferences.getInstance().then((p) {
      if (mounted) setState(() => _p = p);
    });
  }

  Set<String> _set(String key) => (_p?.getStringList(key) ?? []).toSet();

  void _toggle(String key, String id, bool on) {
    final s = _set(key);
    on ? s.add(id) : s.remove(id);
    _p?.setStringList(key, s.toList());
    setState(() {});
  }

  void _copy(String text) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text('Copied')));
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

  Widget _para(String text) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Text(text, style: const TextStyle(fontSize: 16, height: 1.45)),
      );

  Widget _heading(String text) => Padding(
        padding: const EdgeInsets.only(top: 20, bottom: 8),
        child: Text(text,
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.w700)),
      );

  Widget _note(String text, {bool warn = false}) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      margin: const EdgeInsets.only(top: 8, bottom: 4),
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: BoxDecoration(
        color: warn ? scheme.errorContainer : scheme.surfaceContainerHigh,
        border: Border(
            left: BorderSide(color: warn ? scheme.error : scheme.primary, width: 3)),
        borderRadius: const BorderRadius.horizontal(right: Radius.circular(12)),
      ),
      child: Text(text,
          style: TextStyle(
              fontSize: 15,
              height: 1.45,
              color: warn ? scheme.onErrorContainer : null)),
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

  Widget _planCard(ResetPlan plan) {
    final scheme = Theme.of(context).colorScheme;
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
      await Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => PlanPage(plan: plan, prefs: _p!)));
      setState(() {});
    });
  }

  // ---------- Course ----------

  Widget _courseTab() {
    final done = _set(lessonsDoneKey);
    final scheme = Theme.of(context).colorScheme;
    final all = [for (final m in repairModules) ...lessonIndexes(m)];
    final finished = all.where((i) => done.contains('$i')).length;
    return _page([
      Text('The Repair Course',
          style: Theme.of(context)
              .textTheme
              .titleLarge
              ?.copyWith(fontWeight: FontWeight.w700)),
      _para(repairIntro),
      _note(safetyNote, warn: true),
      const SizedBox(height: 8),
      LinearProgressIndicator(
          value: all.isEmpty ? 0 : finished / all.length,
          borderRadius: BorderRadius.circular(4)),
      const SizedBox(height: 4),
      Text('$finished of ${all.length} lessons done · ${repairModules.length} modules',
          style: Theme.of(context).textTheme.bodySmall),
      const SizedBox(height: 8),
      for (var mi = 0; mi < repairModules.length; mi++)
        Builder(builder: (_) {
          final m = repairModules[mi];
          final idx = lessonIndexes(m);
          final d = idx.where((i) => done.contains('$i')).length;
          final q = quizFor(m);
          final hist = q == null ? <Attempt>[] : quizHistory(_p, q.id);
          final best = q == null
              ? ''
              : hist.isEmpty
                  ? ''
                  : ' · quiz best ${_p?.getInt(quizBestKey(q.id)) ?? hist.last.score}/${q.questions.length}';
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
            Text('$d/${idx.length} lessons$best',
                style: Theme.of(context).textTheme.bodySmall),
          ], onTap: () => openModule(context, m, onDone: () => setState(() {})));
        }),
    ]);
  }

  // ---------- Scripts ----------

  Widget _scriptsTab() {
    final scheme = Theme.of(context).colorScheme;
    final shown =
        scripts.where((s) => _group == 'All' || s.group == _group).toList();
    const groupNames = {
      'Starting': 'Starting a talk',
      'During': 'During an argument',
      'After': 'Afterwards',
      'Trust': 'Trust',
      'Distance': 'Long distance',
    };
    return _page([
      _para(
          'Word-for-word starting points for hard moments. Fill in the [brackets], then say it in your own voice.'),
      const SizedBox(height: 4),
      Wrap(spacing: 8, runSpacing: 4, children: [
        for (final g in ['All', ...scriptGroups])
          ChoiceChip(
            label: Text(g == 'All' ? 'All' : groupNames[g]!),
            selected: _group == g,
            onSelected: (_) => setState(() => _group = g),
          ),
      ]),
      for (final s in shown)
        _card([
          Text(s.title,
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
          const SizedBox(height: 2),
          Text(s.when, style: TextStyle(color: scheme.onSurfaceVariant)),
          const SizedBox(height: 10),
          for (final line in s.lines)
            Container(
              margin: const EdgeInsets.only(bottom: 6),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: scheme.primaryContainer,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text('“$line”',
                  style: TextStyle(
                      fontSize: 15, height: 1.4, color: scheme.onPrimaryContainer)),
            ),
          const SizedBox(height: 4),
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(Icons.lightbulb_outline, size: 18, color: scheme.primary),
            const SizedBox(width: 6),
            Expanded(
                child:
                    Text(s.tip, style: const TextStyle(fontStyle: FontStyle.italic))),
          ]),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: () => _copy(s.lines.join('\n')),
              icon: const Icon(Icons.copy, size: 18),
              label: const Text('Copy'),
            ),
          ),
        ]),
    ]);
  }

  // ---------- Steps ----------

  Widget _matterMeter() {
    final scheme = Theme.of(context).colorScheme;
    String verdict;
    if (_me >= 7 && _them >= 7) {
      verdict = 'You both care a lot. This is a real issue: slow down and use the 8 steps below.';
    } else if (_me == _them) {
      verdict = 'Tied. Take turns: whoever gave way last time gets this one.';
    } else if (_me > _them) {
      verdict = 'It matters more to you, so you get this one. Say thanks, and no score-keeping.';
    } else {
      verdict = 'It matters more to them, so they get this one. Let it go gracefully.';
    }
    Widget slider(String label, int v, ValueChanged<int> on) => Row(children: [
          SizedBox(width: 56, child: Text(label, style: const TextStyle(fontWeight: FontWeight.w600))),
          Expanded(
            child: Slider(
              value: v.toDouble(),
              min: 1,
              max: 10,
              divisions: 9,
              label: '$v',
              onChanged: (x) => on(x.round()),
            ),
          ),
          SizedBox(
              width: 28,
              child: Text('$v',
                  textAlign: TextAlign.right,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700))),
        ]);
    return _card([
      const Text('Matter meter',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
      const SizedBox(height: 4),
      Text('For small, everyday disagreements. Each of you says how much it matters, 1 to 10.',
          style: TextStyle(color: scheme.onSurfaceVariant)),
      const SizedBox(height: 8),
      slider('Me', _me, (v) => setState(() => _me = v)),
      slider('Them', _them, (v) => setState(() => _them = v)),
      Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: scheme.primaryContainer,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(verdict,
            style: TextStyle(color: scheme.onPrimaryContainer, fontWeight: FontWeight.w600)),
      ),
      const SizedBox(height: 6),
      Text('Not for values, safety or big life decisions.',
          style: TextStyle(fontSize: 13, color: scheme.onSurfaceVariant)),
    ]);
  }

  Widget _cycleCard() {
    final scheme = Theme.of(context).colorScheme;
    List<String> answers = [];
    try {
      final raw = _p?.getString(_cycleKey);
      if (raw != null) answers = List<String>.from(jsonDecode(raw) as List);
    } catch (_) {}
    final filled = answers.where((a) => a.trim().isNotEmpty).length;
    final name = answers.length > 4 ? answers[4].trim() : '';
    return _card([
      Row(children: [
        Icon(Icons.loop, color: scheme.primary),
        const SizedBox(width: 8),
        Expanded(
          child: Text(name.isEmpty ? 'Our conflict cycle' : 'Our loop: $name',
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
        ),
      ]),
      const SizedBox(height: 4),
      Text(
          filled == 0
              ? 'Map the loop you two fall into: what each of you does, what each of you fears, and how you will each break it.'
              : '$filled of ${cycleMapPrompts.length} answered.',
          style: TextStyle(color: scheme.onSurfaceVariant)),
      if (answers.length > 6 && (answers[5].trim().isNotEmpty || answers[6].trim().isNotEmpty)) ...[
        const SizedBox(height: 8),
        if (answers[5].trim().isNotEmpty) Text('I will: ${answers[5].trim()}'),
        if (answers[6].trim().isNotEmpty) Text('I’ll ask them to: ${answers[6].trim()}'),
      ],
      const SizedBox(height: 8),
      FilledButton.tonalIcon(
        onPressed: () async {
          await Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => _CycleMapPage(prefs: _p!)));
          setState(() {});
        },
        icon: Icon(filled == 0 ? Icons.edit_note : Icons.edit),
        label: Text(filled == 0 ? 'Map our cycle' : 'Open and edit'),
      ),
    ]);
  }

  Widget _stepsTab() {
    final scheme = Theme.of(context).colorScheme;
    final phrases = scripts.firstWhere((s) => s.title == 'Repair phrases').lines;
    const habits = [
      ['Criticism', 'attacking who they are', 'A gentle complaint about one action'],
      ['Contempt', 'mocking, eye-rolling, sarcasm', 'Appreciation and respect'],
      ['Defensiveness', 'excuses and counter-attacks', 'Owning your part, even a small one'],
      ['Shutting down', 'going silent, walling off', 'A named break, then coming back'],
    ];
    return _page([
      _para('Tools for before, during and after a disagreement.'),
      _heading('Before you talk'),
      _planCard(connectFirstPlan),
      _matterMeter(),
      _heading('Understand your pattern'),
      _cycleCard(),
      _heading('During a disagreement'),
      _planCard(conflictPlan),
      _card([
        const Text('Repair phrases',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
        const SizedBox(height: 4),
        for (final p in phrases)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: Row(children: [
              Expanded(child: Text('“$p”', style: const TextStyle(fontSize: 15))),
              IconButton(
                  icon: const Icon(Icons.copy, size: 18),
                  onPressed: () => _copy(p)),
            ]),
          ),
        Text('If your partner offers one, take it, even if it is clumsy.',
            style: TextStyle(fontSize: 13, color: scheme.onSurfaceVariant)),
      ]),
      Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: EdgeInsets.zero,
          title: const Text('Four habits that hurt, and what to do instead',
              style: TextStyle(fontWeight: FontWeight.w700)),
          children: [
            for (final h in habits)
              _card([
                Text(h[0], style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                Text(h[1], style: TextStyle(color: scheme.onSurfaceVariant)),
                const SizedBox(height: 6),
                Row(children: [
                  Icon(Icons.arrow_forward, size: 18, color: scheme.primary),
                  const SizedBox(width: 6),
                  Expanded(
                      child: Text(h[2], style: const TextStyle(fontWeight: FontWeight.w600))),
                ]),
              ]),
          ],
        ),
      ),
    ]);
  }

  // ---------- Reconnect ----------

  Widget _reconnectTab() {
    final scheme = Theme.of(context).colorScheme;
    return _page([
      _para(
          'Practical ways to bring back emotional and physical closeness, in person or at a distance.'),
      for (final p in reconnectPlans) _planCard(p),
      _heading('Reconnect idea'),
      _card([
        Text(reconnectIdeas[_idea],
            style: Theme.of(context)
                .textTheme
                .titleLarge
                ?.copyWith(height: 1.35, color: scheme.onSurface)),
        const SizedBox(height: 12),
        Row(children: [
          TextButton.icon(
            onPressed: () => _copy(reconnectIdeas[_idea]),
            icon: const Icon(Icons.copy),
            label: const Text('Copy'),
          ),
          const Spacer(),
          FilledButton.icon(
            onPressed: () => setState(() {
              var n = _idea;
              while (n == _idea) {
                n = _rng.nextInt(reconnectIdeas.length);
              }
              _idea = n;
            }),
            icon: const Icon(Icons.shuffle),
            label: const Text('Another'),
          ),
        ]),
      ]),
      Text('${reconnectIdeas.length} ideas, including some for long distance.',
          style: TextStyle(fontSize: 13, color: scheme.onSurfaceVariant)),
    ]);
  }

  // ---------- Trust ----------

  Widget _trustTab() {
    return _page([
      _para(
          'Trust is rebuilt slowly, by both people. Pick the plan for your side of it.'),
      _card([
        for (final n in trustNotes)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 3),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('•  '),
              Expanded(child: Text(n, style: const TextStyle(fontSize: 15))),
            ]),
          ),
      ]),
      for (final p in trustPlans) _planCard(p),
      _note(safetyNote, warn: true),
    ]);
  }

  // ---------- Check-in ----------

  Widget _styleCard() {
    final scheme = Theme.of(context).colorScheme;
    final hist = _p?.getStringList(_styleKey) ?? [];
    final last = hist.isEmpty ? null : _parseStyle(hist.last);
    final top = last == null ? null : _topStyle(last);
    final mover = last == null ? null : (last['p']! >= last['w']! ? 'p' : 'w');
    final earlier = hist.reversed.skip(1).take(3).map((h) {
      final d = DateTime.tryParse(h.split('|')[0]);
      final date = d == null ? '' : '${d.month}/${d.day} ';
      return '$date${conflictStyleNames[_topStyle(_parseStyle(h))]}';
    }).join(', ');
    return _card([
      Row(children: [
        Icon(Icons.diversity_3, color: scheme.primary),
        const SizedBox(width: 8),
        const Expanded(
          child: Text('Conflict style',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
        ),
      ]),
      const SizedBox(height: 4),
      const Text(
          'Ten statements that show how you tend to handle disagreement: let it go, talk it out or heated, and whether you push or pull away.'),
      if (last != null) ...[
        const SizedBox(height: 8),
        Text('Latest: ${conflictStyleNames[top]} · ${conflictStyleNames[mover]}',
            style: TextStyle(fontWeight: FontWeight.w700, color: scheme.primary)),
        if (hist.length > 1)
          Text('${hist.length} results saved. Earlier: $earlier',
              style: TextStyle(fontSize: 13, color: scheme.onSurfaceVariant)),
      ],
      const SizedBox(height: 8),
      FilledButton.tonalIcon(
        onPressed: () async {
          await Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => _ConflictStylePage(prefs: _p!)));
          setState(() {});
        },
        icon: Icon(last == null ? Icons.play_arrow : Icons.refresh),
        label: Text(last == null ? 'Take the style check' : 'Retake the style check'),
      ),
    ]);
  }

  List<Widget> _checkinExtras() {
    final scheme = Theme.of(context).colorScheme;
    final done = _set(_milestoneKey);
    final maps = _p?.getStringList(_triggerKey) ?? [];
    return [
      _styleCard(),
      _heading('Milestones  ·  ${done.length} of ${milestones.length}'),
      _card([
        for (var i = 0; i < milestones.length; i++)
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            value: done.contains('$i'),
            onChanged: (v) => _toggle(_milestoneKey, '$i', v ?? false),
            title: Text(milestones[i][0],
                style: const TextStyle(fontWeight: FontWeight.w600)),
            subtitle: Text(milestones[i][1]),
          ),
      ]),
      _heading('Trigger map'),
      _card([
        const Text(
            'After a moment where you overreacted, walk through six questions to understand your own pattern. Saved privately on this device.'),
        const SizedBox(height: 8),
        FilledButton.tonalIcon(
          onPressed: () async {
            await Navigator.of(context).push(MaterialPageRoute(
                builder: (_) => _TriggerMapPage(prefs: _p!)));
            setState(() {});
          },
          icon: const Icon(Icons.psychology_alt_outlined),
          label: const Text('New trigger map'),
        ),
        if (maps.isNotEmpty)
          Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              tilePadding: EdgeInsets.zero,
              title: Text('Past maps (${maps.length})'),
              children: [
                for (final raw in maps.reversed)
                  Builder(builder: (_) {
                    Map<String, dynamic> m;
                    try {
                      m = jsonDecode(raw) as Map<String, dynamic>;
                    } catch (_) {
                      return const SizedBox.shrink();
                    }
                    final date = DateTime.tryParse(m['d'] as String? ?? '');
                    final a = List<String>.from(m['a'] as List? ?? []);
                    return Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: scheme.surfaceContainerHigh,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (date != null)
                            Text('${date.month}/${date.day}/${date.year}',
                                style: TextStyle(
                                    color: scheme.primary,
                                    fontWeight: FontWeight.w600)),
                          for (var i = 0; i < a.length && i < triggerPrompts.length; i++)
                            if (a[i].isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: Text('${triggerPrompts[i]} ${a[i]}'),
                              ),
                        ],
                      ),
                    );
                  }),
              ],
            ),
          ),
      ]),
    ];
  }

  // ---------- Quiz ----------

  Widget _quizTab() {
    final scheme = Theme.of(context).colorScheme;
    final sets = quizSets.where((q) => q.id.startsWith('rp_')).toList();
    return _page([
      ...selfCheckBlock(context, 'Repair', _p!, () => setState(() {}),
          extra: _checkinExtras()),
      _para(
          'One quiz per Repair module. Four answers per question, once a day, and every score is saved so you can compare.'),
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
    return DefaultTabController(
      length: _tabs.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Repair'),
          actions: [progressAction(context, onReturn: () => setState(() {}))],
          bottom: const FolderTabBar(tabs: _tabs),
        ),
        body: _p == null
            ? const Center(child: CircularProgressIndicator())
            : TabBarView(children: [
                _courseTab(),
                _scriptsTab(),
                _stepsTab(),
                _reconnectTab(),
                _trustTab(),
                SteadyTab(prefs: _p!, planCard: _planCard),
                _quizTab(),
              ]),
      ),
    );
  }
}

// ---------- Trigger map ----------

class _TriggerMapPage extends StatefulWidget {
  final SharedPreferences prefs;
  const _TriggerMapPage({required this.prefs});
  @override
  State<_TriggerMapPage> createState() => _TriggerMapPageState();
}

class _TriggerMapPageState extends State<_TriggerMapPage> {
  final _c = List.generate(triggerPrompts.length, (_) => TextEditingController());

  @override
  void dispose() {
    for (final c in _c) {
      c.dispose();
    }
    super.dispose();
  }

  void _save() {
    final vals = [for (final c in _c) c.text.trim()];
    if (vals.every((v) => v.isEmpty)) {
      Navigator.pop(context);
      return;
    }
    final list = widget.prefs.getStringList(_triggerKey) ?? [];
    list.add(jsonEncode({'d': DateTime.now().toIso8601String(), 'a': vals}));
    widget.prefs.setStringList(_triggerKey, list);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Trigger map'),
        actions: [TextButton(onPressed: _save, child: const Text('Save'))],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 48),
            children: [
              const Text(
                  'Think of one recent moment that hit harder than it should have. No judging, just noticing.',
                  style: TextStyle(fontSize: 16, height: 1.45)),
              const SizedBox(height: 12),
              for (var i = 0; i < triggerPrompts.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: TextField(
                    controller: _c[i],
                    minLines: 2,
                    maxLines: 5,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: InputDecoration(
                        labelText: triggerPrompts[i],
                        alignLabelWithHint: true,
                        border: const OutlineInputBorder()),
                  ),
                ),
              FilledButton(
                style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
                onPressed: _save,
                child: const Text('Save trigger map'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


String _topStyle(Map<String, double> m) {
  var best = 'a';
  for (final k in ['v', 'h']) {
    if (m[k]! > m[best]!) best = k;
  }
  return best;
}

Map<String, double> _parseStyle(String raw) {
  final out = {'a': 0.0, 'v': 0.0, 'h': 0.0, 'p': 0.0, 'w': 0.0};
  final parts = raw.split('|');
  if (parts.length < 2) return out;
  final vals = parts[1].split(',');
  const keys = ['a', 'v', 'h', 'p', 'w'];
  for (var i = 0; i < keys.length && i < vals.length; i++) {
    out[keys[i]] = double.tryParse(vals[i]) ?? 0;
  }
  return out;
}

// ---------- Cycle map ----------

class _CycleMapPage extends StatefulWidget {
  final SharedPreferences prefs;
  const _CycleMapPage({required this.prefs});
  @override
  State<_CycleMapPage> createState() => _CycleMapPageState();
}

class _CycleMapPageState extends State<_CycleMapPage> {
  late final List<TextEditingController> _c;

  @override
  void initState() {
    super.initState();
    List<String> saved = [];
    try {
      final raw = widget.prefs.getString(_cycleKey);
      if (raw != null) saved = List<String>.from(jsonDecode(raw) as List);
    } catch (_) {}
    _c = [
      for (var i = 0; i < cycleMapPrompts.length; i++)
        TextEditingController(text: i < saved.length ? saved[i] : '')
    ];
  }

  @override
  void dispose() {
    for (final c in _c) {
      c.dispose();
    }
    super.dispose();
  }

  void _save() {
    widget.prefs.setString(_cycleKey, jsonEncode([for (final c in _c) c.text.trim()]));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Our conflict cycle'),
        actions: [TextButton(onPressed: _save, child: const Text('Save'))],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 48),
            children: [
              const Text(
                  'Most couples fall into the same loop: one pushes, the other pulls away, and each makes the other worse. Map yours, ideally together. The loop is the problem, not either of you.',
                  style: TextStyle(fontSize: 16, height: 1.45)),
              const SizedBox(height: 12),
              for (var i = 0; i < cycleMapPrompts.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: TextField(
                    controller: _c[i],
                    minLines: 1,
                    maxLines: 4,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: InputDecoration(
                        labelText: cycleMapPrompts[i][0],
                        hintText: cycleMapPrompts[i][1],
                        border: const OutlineInputBorder()),
                  ),
                ),
              FilledButton(
                style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
                onPressed: _save,
                child: const Text('Save cycle map'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------- Conflict style check ----------

class _ConflictStylePage extends StatefulWidget {
  final SharedPreferences prefs;
  const _ConflictStylePage({required this.prefs});
  @override
  State<_ConflictStylePage> createState() => _ConflictStylePageState();
}

class _ConflictStylePageState extends State<_ConflictStylePage> {
  final _v = List<int?>.filled(conflictStyleItems.length, null);
  Map<String, double>? _result;

  void _save() {
    final sums = {'a': 0.0, 'v': 0.0, 'h': 0.0, 'p': 0.0, 'w': 0.0};
    final counts = {'a': 0, 'v': 0, 'h': 0, 'p': 0, 'w': 0};
    for (var i = 0; i < conflictStyleItems.length; i++) {
      final k = conflictStyleItems[i][1];
      sums[k] = sums[k]! + (_v[i] ?? 0);
      counts[k] = counts[k]! + 1;
    }
    final avg = {for (final k in sums.keys) k: counts[k] == 0 ? 0.0 : sums[k]! / counts[k]!};
    const keys = ['a', 'v', 'h', 'p', 'w'];
    final hist = widget.prefs.getStringList(_styleKey) ?? [];
    hist.add('${DateTime.now().toIso8601String()}|${keys.map((k) => avg[k]!.toStringAsFixed(1)).join(',')}');
    widget.prefs.setStringList(_styleKey, hist);
    setState(() => _result = avg);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final complete = _v.every((x) => x != null);
    final r = _result;
    String? top, mover;
    if (r != null) {
      top = _topStyle(r);
      mover = r['p']! >= r['w']! ? 'p' : 'w';
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Conflict style')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 48),
            children: [
              const Text(
                  '1 = not like me, 5 = very like me. There is no best style; the goal is to know yours and the other person’s.',
                  style: TextStyle(fontSize: 16, height: 1.45)),
              for (var i = 0; i < conflictStyleItems.length; i++)
                Padding(
                  padding: const EdgeInsets.only(top: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(conflictStyleItems[i][0],
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 6),
                      Wrap(spacing: 8, children: [
                        for (var v = 1; v <= 5; v++)
                          ChoiceChip(
                            label: Text('$v'),
                            selected: _v[i] == v,
                            onSelected: r != null ? null : (_) => setState(() => _v[i] = v),
                          ),
                      ]),
                    ],
                  ),
                ),
              const SizedBox(height: 24),
              if (r == null)
                FilledButton(
                  style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
                  onPressed: complete ? _save : null,
                  child: Text(complete ? 'See my style' : 'Answer all ${conflictStyleItems.length} to finish'),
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
                        Text('${conflictStyleNames[top]} · ${conflictStyleNames[mover]}',
                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.w700, color: scheme.onPrimaryContainer)),
                        const SizedBox(height: 8),
                        Text(conflictStyleNotes[top]!,
                            style: TextStyle(color: scheme.onPrimaryContainer, height: 1.4)),
                        const SizedBox(height: 8),
                        Text(conflictStyleNotes[mover]!,
                            style: TextStyle(color: scheme.onPrimaryContainer, height: 1.4)),
                        const SizedBox(height: 12),
                        for (final k in ['a', 'v', 'h', 'p', 'w'])
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 3),
                            child: Row(children: [
                              SizedBox(
                                  width: 100,
                                  child: Text(conflictStyleNames[k]!,
                                      style: TextStyle(color: scheme.onPrimaryContainer))),
                              Expanded(
                                child: LinearProgressIndicator(
                                    value: (r[k]! - 1) / 4,
                                    borderRadius: BorderRadius.circular(4)),
                              ),
                              const SizedBox(width: 8),
                              Text(r[k]!.toStringAsFixed(1),
                                  style: TextStyle(color: scheme.onPrimaryContainer)),
                            ]),
                          ),
                        const SizedBox(height: 8),
                        Text('Ask the other person to take it too, then compare.',
                            style: TextStyle(
                                fontSize: 13, color: scheme.onPrimaryContainer)),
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
