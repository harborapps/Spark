// People > Test: Attachment patterns check. Two scales (anxious, avoidant),
// rated 1-5. Not a diagnosis. Results are saved only on this device.
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _histKey = 'attach_hist';

/// (statement, scale) where scale 0 = anxious, 1 = avoidant.
const attachItems = <(String, int)>[
  ('When someone I like replies slowly, I start to worry something is wrong.', 0),
  ('When someone pulls back, I wonder what I did wrong.', 0),
  ('I need a lot of reassurance that people care about me.', 0),
  ('My fear of losing someone often feels bigger than what is actually happening.', 0),
  ('I worry that the real me won’t be enough to keep someone interested.', 0),
  ('I’m drawn to people whose affection I have to work for.', 0),
  ('When someone gets very close, part of me wants to pull away.', 1),
  ('I’d rather handle hard feelings alone than lean on someone.', 1),
  ('When a relationship gets hard, part of me wants to leave rather than work through it.', 1),
  ('I get uneasy when someone depends on me emotionally.', 1),
  ('I feel a little suspicious when affection comes easily.', 1),
  ('I keep parts of myself hidden, even from people I’m close to.', 1),
];

class AttachResult {
  final String title;
  final String about;
  final List<String> helps;
  const AttachResult(this.title, this.about, this.helps);
}

AttachResult attachResult(double anx, double avo) {
  const cut = 3.2;
  if (anx >= cut && avo >= cut) {
    return const AttachResult('Push and pull',
        'You may want closeness and fear it at the same time: reaching for people, then backing off when it gets real. This is common, especially after painful relationships.', [
      'Notice which way you’re pulled in the moment, and say it out loud instead of acting it out.',
      'Read "Where your patterns come from" and "Becoming more secure".',
      'Choose steady, consistent people, and give trust in small steps.',
      'If this keeps hurting your relationships, a counselor can help a lot.',
    ]);
  }
  if (anx >= cut) {
    return const AttachResult('Leans anxious',
        'You care a lot about connection and can read silence as danger. That makes slow replies and distance feel bigger than they are.', [
      'Read "When they go quiet" and practice breaking the loop.',
      'Ask for reassurance directly once, instead of testing or chasing.',
      'Keep your own plans and friends so one person isn’t your whole world.',
      'Use Repair > Steady > Before you send for messages you’re anxious about.',
    ]);
  }
  if (avo >= cut) {
    return const AttachResult('Leans avoidant',
        'You value independence and can feel crowded when things get close, so you may pull back just when someone wants more.', [
      'Read "The avoidant pull".',
      'When you need space, say so and say when you’ll reconnect.',
      'Share one real feeling a week with someone you trust.',
      'Notice if easy kindness feels boring or suspicious, and stay with it a little longer.',
    ]);
  }
  return const AttachResult('Mostly secure',
      'You’re mostly comfortable with closeness and with space. Stress can still bring out anxious or avoidant moments; that’s normal.', [
    'Keep choosing consistent people and saying what you need plainly.',
    'Watch the item you scored highest; that’s where stress shows up for you.',
    'Retake in a month or after a big relationship change.',
  ]);
}

List<Map<String, dynamic>> attachHistory(SharedPreferences p) {
  try {
    return [for (final e in jsonDecode(p.getString(_histKey) ?? '[]') as List) Map<String, dynamic>.from(e as Map)];
  } catch (_) {
    return [];
  }
}

/// Card for the People Test tab.
Widget attachmentCheckCard(BuildContext context, SharedPreferences p, VoidCallback refresh) {
  final scheme = Theme.of(context).colorScheme;
  final hist = attachHistory(p);
  String sub = '12 statements · about 3 minutes · not taken yet';
  if (hist.isNotEmpty) {
    final last = hist.last;
    sub = 'Last: ${attachResult((last['anx'] as num).toDouble(), (last['avo'] as num).toDouble()).title} · ${last['d']}';
  }
  return Card(
    elevation: 0,
    margin: const EdgeInsets.symmetric(vertical: 6),
    color: scheme.surfaceContainerLow,
    child: ListTile(
      leading: Icon(Icons.favorite_border, color: scheme.primary),
      title: const Text('Attachment patterns', style: TextStyle(fontWeight: FontWeight.w700)),
      subtitle: Text(sub),
      trailing: const Icon(Icons.chevron_right),
      onTap: () async {
        await Navigator.of(context).push(MaterialPageRoute(builder: (_) => AttachmentPage(prefs: p)));
        refresh();
      },
    ),
  );
}

class AttachmentPage extends StatefulWidget {
  final SharedPreferences prefs;
  const AttachmentPage({super.key, required this.prefs});
  @override
  State<AttachmentPage> createState() => _AttachmentPageState();
}

class _AttachmentPageState extends State<AttachmentPage> {
  final _answers = List<int?>.filled(attachItems.length, null);
  bool _showResult = false;

  (double, double) _scores() {
    double a = 0, v = 0;
    int na = 0, nv = 0;
    for (var i = 0; i < attachItems.length; i++) {
      final x = _answers[i];
      if (x == null) continue;
      if (attachItems[i].$2 == 0) {
        a += x;
        na++;
      } else {
        v += x;
        nv++;
      }
    }
    return (na == 0 ? 0.0 : a / na, nv == 0 ? 0.0 : v / nv);
  }

  Future<void> _finish() async {
    final (anx, avo) = _scores();
    final now = DateTime.now();
    final h = attachHistory(widget.prefs)
      ..add({
        'd': '${now.month}/${now.day}/${now.year}',
        'anx': double.parse(anx.toStringAsFixed(2)),
        'avo': double.parse(avo.toStringAsFixed(2)),
      });
    while (h.length > 30) {
      h.removeAt(0);
    }
    await widget.prefs.setString(_histKey, jsonEncode(h));
    setState(() => _showResult = true);
  }

  Widget _bar(String label, double v, ColorScheme scheme) => Padding(
        padding: const EdgeInsets.only(top: 10),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('$label  ${v.toStringAsFixed(1)} / 5', style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          LinearProgressIndicator(value: (v - 1) / 4, minHeight: 8, borderRadius: BorderRadius.circular(4)),
        ]),
      );

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final answered = _answers.where((a) => a != null).length;
    final hist = attachHistory(widget.prefs);
    return Scaffold(
      appBar: AppBar(title: const Text('Attachment patterns')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: _showResult ? _result(scheme, hist) : _form(scheme, answered),
        ),
      ),
    );
  }

  Widget _form(ColorScheme scheme, int answered) => ListView(padding: const EdgeInsets.fromLTRB(16, 12, 16, 48), children: [
        const Text('How much does each statement sound like you lately? 1 = not at all, 5 = very much.',
            style: TextStyle(fontSize: 16, height: 1.4)),
        const SizedBox(height: 4),
        Text('Based on attachment research. A snapshot to learn from, not a diagnosis.',
            style: TextStyle(fontSize: 13, color: scheme.onSurfaceVariant)),
        for (var i = 0; i < attachItems.length; i++)
          Card(
            elevation: 0,
            margin: const EdgeInsets.only(top: 10),
            color: scheme.surfaceContainerLow,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(attachItems[i].$1, style: const TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  for (var v = 1; v <= 5; v++)
                    ChoiceChip(
                      label: Text('$v'),
                      selected: _answers[i] == v,
                      onSelected: (_) => setState(() => _answers[i] = v),
                    ),
                ]),
              ]),
            ),
          ),
        const SizedBox(height: 16),
        FilledButton(
          style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
          onPressed: answered == attachItems.length ? _finish : null,
          child: Text(answered == attachItems.length ? 'See my result' : '$answered of ${attachItems.length} answered'),
        ),
      ]);

  Widget _result(ColorScheme scheme, List<Map<String, dynamic>> hist) {
    final (anx, avo) = _scores();
    final r = attachResult(anx, avo);
    final prev = hist.length >= 2 ? hist[hist.length - 2] : null;
    return ListView(padding: const EdgeInsets.fromLTRB(16, 12, 16, 48), children: [
      Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: scheme.primaryContainer, borderRadius: BorderRadius.circular(16)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(r.title,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: scheme.onPrimaryContainer)),
          const SizedBox(height: 6),
          Text(r.about, style: TextStyle(fontSize: 15, height: 1.4, color: scheme.onPrimaryContainer)),
        ]),
      ),
      _bar('Anxious side', anx, scheme),
      _bar('Avoidant side', avo, scheme),
      if (prev != null)
        Padding(
          padding: const EdgeInsets.only(top: 10),
          child: Text(
              'Last time (${prev['d']}): anxious ${(prev['anx'] as num).toStringAsFixed(1)}, avoidant ${(prev['avo'] as num).toStringAsFixed(1)}',
              style: TextStyle(color: scheme.onSurfaceVariant)),
        ),
      const SizedBox(height: 16),
      const Text('What helps', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
      for (final h in r.helps)
        Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(Icons.arrow_forward, size: 18, color: scheme.primary),
            const SizedBox(width: 8),
            Expanded(child: Text(h, style: const TextStyle(height: 1.4))),
          ]),
        ),
      const SizedBox(height: 16),
      Text('The "Attachment and overthinking" module on the Learn tab goes deeper. These patterns can change; retake in a month and compare.',
          style: TextStyle(fontSize: 13, color: scheme.onSurfaceVariant)),
      const SizedBox(height: 16),
      OutlinedButton(onPressed: () => Navigator.pop(context), child: const Text('Done')),
    ]);
  }
}
