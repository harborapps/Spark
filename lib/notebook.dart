// Reset > Notebook: a private 90-day notebook. Opening audit, a line a day,
// a check-in every 15 days, monthly focus tasks and a day-90 review.
// Everything is stored only on this device.
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'reset_content.dart';

const _startKey = 'nb_start';
const _auditKey = 'nb_audit_start';
const _endKey = 'nb_audit_end';
const _entriesKey = 'nb_entries';
const _checkKey = 'nb_checkins';
const _tasksKey = 'nb_tasks';

String _day(DateTime d) =>
    '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
DateTime _only(DateTime d) => DateTime(d.year, d.month, d.day);
String _pretty(String key) {
  final d = DateTime.tryParse(key);
  if (d == null) return key;
  const m = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
  return '${m[d.month - 1]} ${d.day}, ${d.year}';
}

class NotebookTab extends StatefulWidget {
  final SharedPreferences prefs;
  const NotebookTab({super.key, required this.prefs});
  @override
  State<NotebookTab> createState() => _NotebookTabState();
}

class _NotebookTabState extends State<NotebookTab> {
  SharedPreferences get _p => widget.prefs;
  final _entry = TextEditingController();
  String _loadedFor = '';

  @override
  void dispose() {
    _entry.dispose();
    super.dispose();
  }

  // ---------- storage ----------

  DateTime? get _start => DateTime.tryParse(_p.getString(_startKey) ?? '');

  List<String> _list(String key) {
    try {
      final raw = _p.getString(key);
      return raw == null ? [] : List<String>.from(jsonDecode(raw) as List);
    } catch (_) {
      return [];
    }
  }

  Map<String, dynamic> _map(String key) {
    try {
      final raw = _p.getString(key);
      return raw == null ? {} : Map<String, dynamic>.from(jsonDecode(raw) as Map);
    } catch (_) {
      return {};
    }
  }

  Map<String, String> get _entries => _map(_entriesKey).map((k, v) => MapEntry(k, '$v'));
  Map<String, List<String>> get _checkins =>
      _map(_checkKey).map((k, v) => MapEntry(k, List<String>.from(v as List)));
  Set<String> get _tasks => (_p.getStringList(_tasksKey) ?? []).toSet();

  int get _dayNum {
    final s = _start;
    if (s == null) return 0;
    return _only(DateTime.now()).difference(_only(s)).inDays + 1;
  }

  void _saveEntry() {
    final e = _entries;
    final t = _entry.text.trim();
    final today = _day(DateTime.now());
    if (t.isEmpty) {
      e.remove(today);
    } else {
      e[today] = t;
    }
    _p.setString(_entriesKey, jsonEncode(e));
    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Saved to your notebook'), duration: Duration(seconds: 2)));
    setState(() {});
  }

  void _toggleTask(String id, bool on) {
    final s = _tasks;
    on ? s.add(id) : s.remove(id);
    _p.setStringList(_tasksKey, s.toList());
    setState(() {});
  }

  Future<void> _restart() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Start a new 90 days?'),
        content: const Text(
            'This clears your audit, daily entries, check-ins and tasks from this notebook. It can’t be undone.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Clear and restart')),
        ],
      ),
    );
    if (ok != true) return;
    for (final k in [_startKey, _auditKey, _endKey, _entriesKey, _checkKey, _tasksKey]) {
      await _p.remove(k);
    }
    _entry.clear();
    _loadedFor = '';
    if (mounted) setState(() {});
  }

  Future<void> _openAudit({required bool end}) async {
    final saved = await Navigator.of(context).push<List<String>>(MaterialPageRoute(
        builder: (_) => _AnswersPage(
              title: end ? 'Day 90 review' : 'Your honest audit',
              intro: end
                  ? 'Answer the same three questions again. Then compare with where you started.'
                  : 'Write the honest version. No sugarcoating and no blaming anyone else. Only you will see this.',
              questions: [for (final q in notebookAudit) q[0]],
              hints: [for (final q in notebookAudit) q[1]],
              initial: _list(end ? _endKey : _auditKey),
            )));
    if (saved == null) return;
    await _p.setString(end ? _endKey : _auditKey, jsonEncode(saved));
    if (!end && _start == null) await _p.setString(_startKey, _day(DateTime.now()));
    if (mounted) setState(() {});
  }

  Future<void> _openCheckIn(int checkpoint) async {
    final saved = await Navigator.of(context).push<List<String>>(MaterialPageRoute(
        builder: (_) => _AnswersPage(
              title: 'Day $checkpoint check-in',
              intro: 'Fifteen more days done. Be honest about what moved and what didn’t.',
              questions: notebookCheckIn,
              hints: const ['', '', ''],
              initial: _checkins['$checkpoint'] ?? [],
            )));
    if (saved == null) return;
    final c = _checkins..['$checkpoint'] = saved;
    await _p.setString(_checkKey, jsonEncode(c));
    if (mounted) setState(() {});
  }

  // ---------- pieces ----------

  Widget _card(List<Widget> children) => Card(
        elevation: 0,
        margin: const EdgeInsets.symmetric(vertical: 6),
        color: Theme.of(context).colorScheme.surfaceContainerLow,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: children),
        ),
      );

  Widget _title(String t, {IconData? icon}) => Row(children: [
        if (icon != null) ...[
          Icon(icon, color: Theme.of(context).colorScheme.primary),
          const SizedBox(width: 8),
        ],
        Expanded(
            child: Text(t, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700))),
      ]);

  Widget _qa(String q, String a) => Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(q, style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 2),
          Text(a.isEmpty ? '(left blank)' : a),
        ]),
      );

  Widget _shell(List<Widget> children) => Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: ListView(padding: const EdgeInsets.fromLTRB(16, 12, 16, 48), children: children),
        ),
      );

  // ---------- build ----------

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final start = _start;

    if (start == null) {
      return _shell([
        const Text('The 90-day notebook',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
        const SizedBox(height: 8),
        const Text(notebookIntro, style: TextStyle(fontSize: 16, height: 1.45)),
        const SizedBox(height: 12),
        for (final ph in notebookPhases)
          _card([
            Text(ph.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            Text(ph.focus, style: TextStyle(color: scheme.onSurfaceVariant)),
          ]),
        const SizedBox(height: 12),
        FilledButton.icon(
          style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
          onPressed: () => _openAudit(end: false),
          icon: const Icon(Icons.edit_note),
          label: const Text('Start with an honest audit'),
        ),
        const SizedBox(height: 8),
        Text('Day 1 starts when you save the audit.',
            textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodySmall),
      ]);
    }

    final day = _dayNum;
    final int shown = day.clamp(1, 90).toInt();
    final int phaseIdx = ((shown - 1) ~/ 30).clamp(0, 2).toInt();
    final phase = notebookPhases[phaseIdx];
    final entries = _entries;
    final todayKey = _day(DateTime.now());
    if (_loadedFor != todayKey) {
      _entry.text = entries[todayKey] ?? '';
      _loadedFor = todayKey;
    }
    final prompt = notebookDailyPrompts[(day - 1) % notebookDailyPrompts.length];

    // streak of consecutive days with an entry, ending today or yesterday
    var streak = 0;
    var d = entries.containsKey(todayKey)
        ? _only(DateTime.now())
        : _only(DateTime.now()).subtract(const Duration(days: 1));
    while (entries.containsKey(_day(d))) {
      streak++;
      d = d.subtract(const Duration(days: 1));
    }

    final checkins = _checkins;
    final due = [
      for (var c = 15; c <= 90; c += 15)
        if (day >= c && !checkins.containsKey('$c')) c
    ];
    final audit = _list(_auditKey);
    final endAudit = _list(_endKey);
    final tasks = _tasks;
    final past = entries.keys.where((k) => k != todayKey).toList()..sort((a, b) => b.compareTo(a));

    return _shell([
      _card([
        Row(children: [
          Expanded(
            child: Text(day > 90 ? '90 days complete' : 'Day $shown of 90',
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
          ),
          PopupMenuButton<String>(
            onSelected: (_) => _restart(),
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'restart', child: Text('Start a new 90 days')),
            ],
          ),
        ]),
        Text('${phase.title} · ${phase.focus}', style: TextStyle(color: scheme.primary)),
        const SizedBox(height: 10),
        LinearProgressIndicator(value: shown / 90, borderRadius: BorderRadius.circular(4)),
        const SizedBox(height: 6),
        Text(
            'Started ${_pretty(_day(start))} · ${entries.length} day${entries.length == 1 ? '' : 's'} written'
            '${streak > 0 ? ' · streak $streak' : ''}',
            style: Theme.of(context).textTheme.bodySmall),
      ]),

      for (final c in due)
        Card(
          elevation: 0,
          margin: const EdgeInsets.symmetric(vertical: 6),
          color: scheme.primaryContainer,
          child: ListTile(
            leading: Icon(Icons.flag, color: scheme.onPrimaryContainer),
            title: Text('Day $c check-in is ready',
                style: TextStyle(fontWeight: FontWeight.w700, color: scheme.onPrimaryContainer)),
            subtitle: Text('Three honest questions, about 5 minutes.',
                style: TextStyle(color: scheme.onPrimaryContainer)),
            trailing: Icon(Icons.chevron_right, color: scheme.onPrimaryContainer),
            onTap: () => _openCheckIn(c),
          ),
        ),

      if (day >= 90)
        _card([
          _title('Day 90 review', icon: Icons.emoji_events_outlined),
          const SizedBox(height: 4),
          Text(endAudit.isEmpty
              ? 'Answer your opening questions again and see how far you have come.'
              : 'Your answers now, next to where you started.'),
          if (endAudit.isNotEmpty)
            for (var i = 0; i < notebookAudit.length; i++) ...[
              const Divider(height: 24),
              Text(notebookAudit[i][0], style: const TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(height: 4),
              Text('Then: ${i < audit.length && audit[i].isNotEmpty ? audit[i] : '(blank)'}',
                  style: TextStyle(color: scheme.onSurfaceVariant)),
              const SizedBox(height: 4),
              Text('Now: ${i < endAudit.length && endAudit[i].isNotEmpty ? endAudit[i] : '(blank)'}'),
            ],
          const SizedBox(height: 10),
          FilledButton.tonal(
            onPressed: () => _openAudit(end: true),
            child: Text(endAudit.isEmpty ? 'Do the review' : 'Edit review'),
          ),
        ]),

      _card([
        _title('Today', icon: Icons.edit_outlined),
        const SizedBox(height: 4),
        Text(prompt, style: TextStyle(color: scheme.onSurfaceVariant)),
        const SizedBox(height: 10),
        TextField(
          controller: _entry,
          minLines: 3,
          maxLines: 8,
          textCapitalization: TextCapitalization.sentences,
          decoration: const InputDecoration(
              hintText: 'A few honest lines is plenty', border: OutlineInputBorder()),
        ),
        const SizedBox(height: 8),
        Align(
          alignment: Alignment.centerRight,
          child: FilledButton(onPressed: _saveEntry, child: const Text('Save')),
        ),
      ]),

      _card([
        _title('This month’s focus', icon: Icons.checklist),
        const SizedBox(height: 2),
        Text(phase.focus, style: TextStyle(color: scheme.onSurfaceVariant)),
        for (var t = 0; t < phase.tasks.length; t++)
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            value: tasks.contains('$phaseIdx:$t'),
            onChanged: (v) => _toggleTask('$phaseIdx:$t', v ?? false),
            title: Text(phase.tasks[t]),
          ),
        Theme(
          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
          child: ExpansionTile(
            tilePadding: EdgeInsets.zero,
            title: const Text('All three months'),
            children: [
              for (var p = 0; p < notebookPhases.length; p++)
                if (p != phaseIdx)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(notebookPhases[p].title,
                          style: const TextStyle(fontWeight: FontWeight.w700)),
                      for (var t = 0; t < notebookPhases[p].tasks.length; t++)
                        CheckboxListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          controlAffinity: ListTileControlAffinity.leading,
                          value: tasks.contains('$p:$t'),
                          onChanged: (v) => _toggleTask('$p:$t', v ?? false),
                          title: Text(notebookPhases[p].tasks[t]),
                        ),
                    ]),
                  ),
            ],
          ),
        ),
      ]),

      _card([
        Theme(
          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
          child: ExpansionTile(
            tilePadding: EdgeInsets.zero,
            leading: Icon(Icons.flag_outlined, color: scheme.primary),
            title: const Text('Your starting point',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
            childrenPadding: const EdgeInsets.only(bottom: 8),
            expandedCrossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var i = 0; i < notebookAudit.length; i++)
                _qa(notebookAudit[i][0], i < audit.length ? audit[i] : ''),
              const SizedBox(height: 8),
              TextButton(onPressed: () => _openAudit(end: false), child: const Text('Edit audit')),
            ],
          ),
        ),
      ]),

      if (checkins.isNotEmpty)
        _card([
          Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              tilePadding: EdgeInsets.zero,
              leading: Icon(Icons.fact_check_outlined, color: scheme.primary),
              title: Text('Check-ins (${checkins.length} of 6)',
                  style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
              expandedCrossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final c in (checkins.keys.toList()..sort((a, b) => int.parse(a) - int.parse(b))))
                  InkWell(
                    onTap: () => _openCheckIn(int.parse(c)),
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text('Day $c', style: TextStyle(color: scheme.primary, fontWeight: FontWeight.w700)),
                        for (var i = 0; i < notebookCheckIn.length; i++)
                          _qa(notebookCheckIn[i], i < checkins[c]!.length ? checkins[c]![i] : ''),
                      ]),
                    ),
                  ),
              ],
            ),
          ),
        ]),

      if (past.isNotEmpty)
        _card([
          Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              tilePadding: EdgeInsets.zero,
              leading: Icon(Icons.menu_book_outlined, color: scheme.primary),
              title: Text('Past entries (${past.length})',
                  style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
              expandedCrossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final k in past.take(90))
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(_pretty(k),
                          style: TextStyle(color: scheme.primary, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 2),
                      Text(entries[k]!),
                    ]),
                  ),
              ],
            ),
          ),
        ]),
    ]);
  }
}

class _AnswersPage extends StatefulWidget {
  final String title;
  final String intro;
  final List<String> questions;
  final List<String> hints;
  final List<String> initial;
  const _AnswersPage({
    required this.title,
    required this.intro,
    required this.questions,
    required this.hints,
    required this.initial,
  });
  @override
  State<_AnswersPage> createState() => _AnswersPageState();
}

class _AnswersPageState extends State<_AnswersPage> {
  late final List<TextEditingController> _c = [
    for (var i = 0; i < widget.questions.length; i++)
      TextEditingController(text: i < widget.initial.length ? widget.initial[i] : '')
  ];

  @override
  void dispose() {
    for (final c in _c) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 48),
            children: [
              Text(widget.intro, style: const TextStyle(fontSize: 16, height: 1.45)),
              for (var i = 0; i < widget.questions.length; i++) ...[
                const SizedBox(height: 18),
                Text(widget.questions[i],
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                if (widget.hints[i].isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(widget.hints[i], style: TextStyle(color: scheme.onSurfaceVariant)),
                  ),
                const SizedBox(height: 8),
                TextField(
                  controller: _c[i],
                  minLines: 3,
                  maxLines: 10,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: const InputDecoration(border: OutlineInputBorder()),
                ),
              ],
              const SizedBox(height: 20),
              FilledButton(
                style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
                onPressed: () => Navigator.pop(context, [for (final c in _c) c.text.trim()]),
                child: const Text('Save'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
