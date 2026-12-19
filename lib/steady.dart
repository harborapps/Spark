// Repair > Steady: daily practice, 2-minute settle, before-you-send check,
// say/do tracker and letting go. Everything is saved only on this device.
import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'repair_content.dart';
import 'reset_content.dart' show ResetPlan;

const _practiceKey = 'repair_steady_log'; // {"2026-12-19": [0,2,4], ...}
const _sayDoKey = 'repair_saydo'; // [{"t":..,"c":iso,"s":"open|kept|missed","r":iso}]

String _day(DateTime d) =>
    '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

class SteadyTab extends StatefulWidget {
  final SharedPreferences prefs;
  final Widget Function(ResetPlan plan) planCard;
  const SteadyTab({super.key, required this.prefs, required this.planCard});
  @override
  State<SteadyTab> createState() => _SteadyTabState();
}

class _SteadyTabState extends State<SteadyTab> {
  SharedPreferences get _p => widget.prefs;

  // ---------- storage ----------

  Map<String, List<int>> _log() {
    try {
      final raw = _p.getString(_practiceKey);
      if (raw == null) return {};
      final m = jsonDecode(raw) as Map<String, dynamic>;
      return m.map((k, v) => MapEntry(k, List<int>.from(v as List)));
    } catch (_) {
      return {};
    }
  }

  void _tick(int i, bool on) {
    final log = _log();
    final today = _day(DateTime.now());
    final s = (log[today] ?? []).toSet();
    on ? s.add(i) : s.remove(i);
    log[today] = s.toList()..sort();
    // keep the last 120 days
    final keys = log.keys.toList()..sort();
    while (keys.length > 120) {
      log.remove(keys.removeAt(0));
    }
    _p.setString(_practiceKey, jsonEncode(log));
    setState(() {});
  }

  List<Map<String, dynamic>> _promises() {
    try {
      final raw = _p.getString(_sayDoKey);
      if (raw == null) return [];
      return List<Map<String, dynamic>>.from(
          (jsonDecode(raw) as List).map((e) => Map<String, dynamic>.from(e as Map)));
    } catch (_) {
      return [];
    }
  }

  void _savePromises(List<Map<String, dynamic>> list) {
    _p.setString(_sayDoKey, jsonEncode(list));
    setState(() {});
  }

  // ---------- building blocks ----------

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

  Widget _card(List<Widget> children) => Card(
        elevation: 0,
        margin: const EdgeInsets.symmetric(vertical: 6),
        color: Theme.of(context).colorScheme.surfaceContainerLow,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: children),
        ),
      );

  // ---------- daily practice ----------

  Widget _practiceCard() {
    final scheme = Theme.of(context).colorScheme;
    final log = _log();
    final now = DateTime.now();
    final today = (log[_day(now)] ?? []).toSet();
    bool full(DateTime d) => (log[_day(d)] ?? []).length >= steadyPractice.length;

    var streak = 0;
    var d = full(now) ? now : now.subtract(const Duration(days: 1));
    while (full(d)) {
      streak++;
      d = d.subtract(const Duration(days: 1));
    }
    final last14 = [for (var i = 13; i >= 0; i--) now.subtract(Duration(days: i))];
    final done14 = last14.where(full).length;

    return _card([
      Row(children: [
        Icon(Icons.self_improvement, color: scheme.primary),
        const SizedBox(width: 8),
        const Expanded(
          child: Text('Today’s steady practice',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
        ),
        Text('${today.length}/${steadyPractice.length}',
            style: TextStyle(color: scheme.primary, fontWeight: FontWeight.w600)),
      ]),
      const SizedBox(height: 4),
      Text('About 10 minutes. Tick each one as you do it.',
          style: TextStyle(color: scheme.onSurfaceVariant)),
      for (var i = 0; i < steadyPractice.length; i++)
        CheckboxListTile(
          contentPadding: EdgeInsets.zero,
          controlAffinity: ListTileControlAffinity.leading,
          value: today.contains(i),
          onChanged: (v) => _tick(i, v ?? false),
          title: Text(steadyPractice[i][0],
              style: const TextStyle(fontWeight: FontWeight.w600)),
          subtitle: Text(steadyPractice[i][1]),
          secondary: i == 0
              ? IconButton(
                  tooltip: 'Start 2-minute settle',
                  icon: const Icon(Icons.air),
                  onPressed: () async {
                    final finished = await Navigator.of(context).push<bool>(
                        MaterialPageRoute(builder: (_) => const SettlePage()));
                    if (finished == true && mounted) _tick(0, true);
                  },
                )
              : null,
        ),
      const SizedBox(height: 8),
      Row(children: [
        for (final day in last14)
          Expanded(
            child: Container(
              height: 10,
              margin: const EdgeInsets.symmetric(horizontal: 1.5),
              decoration: BoxDecoration(
                color: full(day)
                    ? scheme.primary
                    : (log[_day(day)]?.isNotEmpty ?? false)
                        ? scheme.primary.withValues(alpha: 0.35)
                        : scheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),
      ]),
      const SizedBox(height: 6),
      Text(
          'Last 14 days: $done14 full days'
          '${streak > 0 ? ' · streak $streak day${streak == 1 ? '' : 's'}' : ''}',
          style: Theme.of(context).textTheme.bodySmall),
    ]);
  }

  // ---------- say / do ----------

  Future<void> _addPromise() async {
    final c = TextEditingController();
    final text = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('I said I would…'),
        content: TextField(
          controller: c,
          autofocus: true,
          textCapitalization: TextCapitalization.sentences,
          decoration: const InputDecoration(
              hintText: 'Pick up the groceries by 6', border: OutlineInputBorder()),
          onSubmitted: (v) => Navigator.pop(ctx, v),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(ctx, c.text), child: const Text('Add')),
        ],
      ),
    );
    c.dispose();
    if (text == null || text.trim().isEmpty) return;
    final list = _promises()
      ..add({'t': text.trim(), 'c': DateTime.now().toIso8601String(), 's': 'open'});
    _savePromises(list);
  }

  void _resolve(int index, String status) {
    final list = _promises();
    list[index]['s'] = status;
    list[index]['r'] = DateTime.now().toIso8601String();
    _savePromises(list);
  }

  void _remove(int index) {
    final list = _promises()..removeAt(index);
    _savePromises(list);
  }

  Widget _sayDoCard() {
    final scheme = Theme.of(context).colorScheme;
    final list = _promises();
    final cutoff = DateTime.now().subtract(const Duration(days: 30));
    final recent = list.where((p) {
      if (p['s'] == 'open') return false;
      final r = DateTime.tryParse(p['r'] as String? ?? '');
      return r != null && r.isAfter(cutoff);
    }).toList();
    final kept = recent.where((p) => p['s'] == 'kept').length;
    final open = [
      for (var i = 0; i < list.length; i++)
        if (list[i]['s'] == 'open') i
    ];
    final closed = [
      for (var i = list.length - 1; i >= 0; i--)
        if (list[i]['s'] != 'open') i
    ];

    return _card([
      Row(children: [
        Icon(Icons.handshake_outlined, color: scheme.primary),
        const SizedBox(width: 8),
        const Expanded(
          child: Text('Say / do tracker',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
        ),
        if (recent.isNotEmpty)
          Text('$kept/${recent.length} kept',
              style: TextStyle(color: scheme.primary, fontWeight: FontWeight.w600)),
      ]),
      const SizedBox(height: 4),
      Text(
          'Log small things you say you will do, then mark them kept or missed. Trust is rebuilt here, one kept promise at a time.',
          style: TextStyle(color: scheme.onSurfaceVariant)),
      if (recent.isNotEmpty) ...[
        const SizedBox(height: 8),
        LinearProgressIndicator(
            value: kept / recent.length, borderRadius: BorderRadius.circular(4)),
        const SizedBox(height: 4),
        Text('Last 30 days: ${(kept * 100 / recent.length).round()}% kept',
            style: Theme.of(context).textTheme.bodySmall),
      ],
      for (final i in open)
        Container(
          margin: const EdgeInsets.only(top: 8),
          padding: const EdgeInsets.fromLTRB(12, 6, 4, 6),
          decoration: BoxDecoration(
            color: scheme.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(children: [
            Expanded(child: Text(list[i]['t'] as String? ?? '')),
            IconButton(
                tooltip: 'Kept',
                icon: Icon(Icons.check_circle_outline, color: scheme.primary),
                onPressed: () => _resolve(i, 'kept')),
            IconButton(
                tooltip: 'Missed',
                icon: Icon(Icons.cancel_outlined, color: scheme.error),
                onPressed: () => _resolve(i, 'missed')),
          ]),
        ),
      const SizedBox(height: 8),
      FilledButton.tonalIcon(
        onPressed: _addPromise,
        icon: const Icon(Icons.add),
        label: const Text('Add a promise'),
      ),
      if (closed.isNotEmpty)
        Theme(
          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
          child: ExpansionTile(
            tilePadding: EdgeInsets.zero,
            title: Text('History (${closed.length})'),
            subtitle: const Text('Long-press an item to delete it'),
            children: [
              for (final i in closed.take(50))
                ListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                      list[i]['s'] == 'kept' ? Icons.check_circle : Icons.cancel,
                      color: list[i]['s'] == 'kept' ? scheme.primary : scheme.error),
                  title: Text(list[i]['t'] as String? ?? ''),
                  subtitle: Builder(builder: (_) {
                    final r = DateTime.tryParse(list[i]['r'] as String? ?? '');
                    return Text(r == null ? '' : '${r.month}/${r.day}/${r.year}');
                  }),
                  onLongPress: () => _remove(i),
                ),
            ],
          ),
        ),
    ]);
  }

  // ---------- build ----------

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 680),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 48),
          children: [
            _para(steadyIntro),
            Container(
              margin: const EdgeInsets.only(top: 8, bottom: 4),
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
              decoration: BoxDecoration(
                color: scheme.surfaceContainerHigh,
                border: Border(left: BorderSide(color: scheme.primary, width: 3)),
                borderRadius: const BorderRadius.horizontal(right: Radius.circular(12)),
              ),
              child: Text(steadyHonestNote, style: const TextStyle(fontSize: 15, height: 1.45)),
            ),
            _heading('Daily'),
            _practiceCard(),
            _heading('Before you send'),
            _card([
              const Text(
                  'Paste a message you are about to send. It checks for pressure, blame and pleading, and asks a few honest questions. Nothing you type is saved.'),
              const SizedBox(height: 8),
              FilledButton.tonalIcon(
                onPressed: () => Navigator.of(context)
                    .push(MaterialPageRoute(builder: (_) => const SendCheckPage())),
                icon: const Icon(Icons.outgoing_mail),
                label: const Text('Check a message'),
              ),
            ]),
            _heading('Keep your word'),
            _sayDoCard(),
            _heading('Three fix-it mistakes'),
            for (final m in fixItMistakes)
              _card([
                Text(m[0], style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text(m[1], style: TextStyle(color: scheme.onSurfaceVariant)),
                const SizedBox(height: 6),
                Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Icon(Icons.arrow_forward, size: 18, color: scheme.primary),
                  const SizedBox(width: 6),
                  Expanded(
                      child: Text(m[2], style: const TextStyle(fontWeight: FontWeight.w600))),
                ]),
              ]),
            _heading('When they need space or say no'),
            widget.planCard(letGoPlan),
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                  'The "Space, endings and letting go" module in the Course tab goes deeper.',
                  style: TextStyle(fontSize: 13, color: scheme.onSurfaceVariant)),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------- 2-minute settle ----------

class SettlePage extends StatefulWidget {
  const SettlePage({super.key});
  @override
  State<SettlePage> createState() => _SettlePageState();
}

class _SettlePageState extends State<SettlePage> {
  static const _total = 120; // seconds
  static const _cycle = 10; // in 4, out 6
  Timer? _timer;
  int _t = 0;
  bool _running = false;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _start() {
    _timer?.cancel();
    setState(() {
      _t = 0;
      _running = true;
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (tm) {
      if (!mounted) return;
      setState(() => _t++);
      if (_t >= _total) {
        tm.cancel();
        setState(() => _running = false);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final done = _t >= _total;
    final phase = _t % _cycle;
    final breathingIn = phase < 4;
    final left = _total - _t;
    // circle grows while breathing in, shrinks while breathing out
    final scale = !_running
        ? 0.6
        : breathingIn
            ? 0.6 + 0.4 * ((phase + 1) / 4)
            : 1.0 - 0.4 * ((phase - 3) / 6);
    return Scaffold(
      appBar: AppBar(title: const Text('2-minute settle')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(
              done
                  ? 'Done. Notice how your body feels now.'
                  : !_running
                      ? 'Sit comfortably. Breathe in through your nose for 4, out slowly for 6.'
                      : breathingIn
                          ? 'Breathe in…'
                          : 'Breathe out, slowly…',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: 220,
              height: 220,
              child: Center(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 950),
                  curve: Curves.easeInOut,
                  width: 220 * scale,
                  height: 220 * scale,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: scheme.primaryContainer,
                    border: Border.all(color: scheme.primary, width: 3),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    _running ? '${left ~/ 60}:${(left % 60).toString().padLeft(2, '0')}' : '',
                    style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        color: scheme.onPrimaryContainer),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
            if (done)
              FilledButton(
                style: FilledButton.styleFrom(minimumSize: const Size(220, 52)),
                onPressed: () => Navigator.pop(context, true),
                child: const Text('Mark done'),
              )
            else
              FilledButton.icon(
                style: FilledButton.styleFrom(minimumSize: const Size(220, 52)),
                onPressed: _running ? null : _start,
                icon: const Icon(Icons.play_arrow),
                label: Text(_running ? 'Keep breathing' : 'Start'),
              ),
          ]),
        ),
      ),
    );
  }
}

// ---------- Before you send ----------

class SendCheckPage extends StatefulWidget {
  const SendCheckPage({super.key});
  @override
  State<SendCheckPage> createState() => _SendCheckPageState();
}

class _SendCheckPageState extends State<SendCheckPage> {
  final _c = TextEditingController();
  final _ctx = List<bool>.filled(sendContext.length, false);
  bool _checked = false;

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  List<List<String>> _flags(String text) {
    final out = <List<String>>[];
    for (final f in sendFlags) {
      if (RegExp(f[0], caseSensitive: false).hasMatch(text)) out.add([f[1], f[2]]);
    }
    final words = text.trim().split(RegExp(r'\s+')).where((w) => w.isNotEmpty).length;
    if (words > 80) {
      out.add(['Long message ($words words)',
          'Long messages ask a lot of the reader. Keep it to a few sentences; save the rest for in person.']);
    }
    final shouty = RegExp(r'\b[A-Z]{3,}\b').allMatches(text).length;
    if (shouty >= 2) {
      out.add(['Capitals', 'Several words in capitals read as shouting.']);
    }
    final questions = '?'.allMatches(text).length;
    if (questions >= 3) {
      out.add(['Many questions', 'Several questions at once feel like an interrogation. Ask one, or none.']);
    }
    return out;
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final flags = _checked ? _flags(_c.text) : <List<String>>[];
    final ctxCount = _ctx.where((x) => x).length;
    final score = flags.length + ctxCount + (_ctx[0] ? 1 : 0); // an unanswered message counts double
    String verdict;
    Color bg;
    Color fg;
    if (score == 0) {
      verdict = 'Reads calm. Send it if you would be fine with no reply.';
      bg = scheme.primaryContainer;
      fg = scheme.onPrimaryContainer;
    } else if (score <= 2) {
      verdict = 'Some pressure. Fix the flagged parts, or wait 20 minutes and read it again.';
      bg = scheme.tertiaryContainer;
      fg = scheme.onTertiaryContainer;
    } else {
      verdict =
          'This reads as pressure. Don’t send it now. Write the feelings in a note for yourself, do the 2-minute settle, and look again tomorrow.';
      bg = scheme.errorContainer;
      fg = scheme.onErrorContainer;
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Before you send')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 48),
            children: [
              TextField(
                controller: _c,
                minLines: 4,
                maxLines: 10,
                textCapitalization: TextCapitalization.sentences,
                onChanged: (_) {
                  if (_checked) setState(() {});
                },
                decoration: const InputDecoration(
                    labelText: 'Your draft message',
                    alignLabelWithHint: true,
                    border: OutlineInputBorder()),
              ),
              const SizedBox(height: 12),
              const Text('Tick anything that is true right now:',
                  style: TextStyle(fontWeight: FontWeight.w600)),
              for (var i = 0; i < sendContext.length; i++)
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  value: _ctx[i],
                  onChanged: (v) => setState(() => _ctx[i] = v ?? false),
                  title: Text(sendContext[i]),
                ),
              const SizedBox(height: 8),
              FilledButton(
                style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
                onPressed: () {
                  FocusScope.of(context).unfocus();
                  setState(() => _checked = true);
                },
                child: const Text('Check it'),
              ),
              if (_checked) ...[
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(12)),
                  child: Text(verdict,
                      style: TextStyle(color: fg, fontWeight: FontWeight.w600, height: 1.4)),
                ),
                if (_ctx[0])
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Text(
                        'They haven’t answered your last message. Another one usually adds pressure; waiting is the steadier move.',
                        style: TextStyle(color: scheme.onSurfaceVariant)),
                  ),
                for (final f in flags)
                  Card(
                    elevation: 0,
                    margin: const EdgeInsets.only(top: 8),
                    color: scheme.surfaceContainerLow,
                    child: ListTile(
                      leading: Icon(Icons.flag_outlined, color: scheme.error),
                      title: Text(f[0], style: const TextStyle(fontWeight: FontWeight.w700)),
                      subtitle: Text(f[1]),
                    ),
                  ),
                if (flags.isEmpty && _c.text.trim().isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Text('No pressure words found in the text itself.',
                        style: TextStyle(color: scheme.onSurfaceVariant)),
                  ),
                const SizedBox(height: 12),
                Text(
                    'This is a simple word check, not a judge. The real test: would you be okay if they never replied?',
                    style: TextStyle(fontSize: 13, color: scheme.onSurfaceVariant)),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
