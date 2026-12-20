import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'assessments.dart';
import 'course.dart';
import 'course_content.dart';
import 'quiz.dart';
import 'quiz_content.dart';
import 'plans.dart' show RatingCheckPage;

// ---------- data helpers ----------

class CheckResult {
  final DateTime when;
  final int total;
  final int max;
  final List<int>? items;
  const CheckResult(this.when, this.total, this.max, this.items);
  double get pct => max == 0 ? 0 : total / max;
}

List<CheckResult> checkHistory(SharedPreferences? p, String key) {
  final out = <CheckResult>[];
  for (final r in p?.getStringList(key) ?? const <String>[]) {
    final parts = r.split('|');
    if (parts.length < 3) continue;
    final when = DateTime.tryParse(parts[0]);
    final total = int.tryParse(parts[1]);
    final max = int.tryParse(parts[2]);
    if (when == null || total == null || max == null) continue;
    List<int>? items;
    if (parts.length > 3 && parts[3].isNotEmpty) {
      items = parts[3].split(',').map((x) => int.tryParse(x) ?? 0).toList();
    }
    out.add(CheckResult(when, total, max, items));
  }
  return out;
}

String _date(DateTime d) => '${d.month}/${d.day}';

int _pct(double v) => (v * 100).round();

Set<String> _days(SharedPreferences? p, String key) =>
    (p?.getStringList(key) ?? const <String>[]).toSet();

int _daysInLast(Set<String> days, int n) {
  final now = DateTime.now();
  var count = 0;
  for (var i = 0; i < n; i++) {
    final d = now.subtract(Duration(days: i));
    final k =
        '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
    if (days.contains(k)) count++;
  }
  return count;
}

// ---------- sparkline ----------

/// A small line chart of values between 0 and 1.
class Sparkline extends StatelessWidget {
  final List<double> values;
  final double height;
  final bool lowerIsBetter;
  const Sparkline(this.values,
      {super.key, this.height = 44, this.lowerIsBetter = false});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SizedBox(
      height: height,
      width: double.infinity,
      child: CustomPaint(
        painter: _SparkPainter(values, scheme.primary, scheme.outlineVariant),
      ),
    );
  }
}

class _SparkPainter extends CustomPainter {
  final List<double> v;
  final Color line;
  final Color grid;
  _SparkPainter(this.v, this.line, this.grid);

  @override
  void paint(Canvas canvas, Size size) {
    final g = Paint()
      ..color = grid
      ..strokeWidth = 1;
    canvas.drawLine(Offset(0, size.height - 1), Offset(size.width, size.height - 1), g);
    if (v.isEmpty) return;
    Offset pt(int i) {
      final x = v.length == 1 ? size.width / 2 : i * size.width / (v.length - 1);
      final y = size.height - 4 - v[i].clamp(0.0, 1.0) * (size.height - 8);
      return Offset(x, y);
    }

    if (v.length > 1) {
      final path = Path()..moveTo(pt(0).dx, pt(0).dy);
      for (var i = 1; i < v.length; i++) {
        path.lineTo(pt(i).dx, pt(i).dy);
      }
      final fill = Path.from(path)
        ..lineTo(pt(v.length - 1).dx, size.height)
        ..lineTo(pt(0).dx, size.height)
        ..close();
      canvas.drawPath(fill, Paint()..color = line.withValues(alpha: 0.12));
      canvas.drawPath(
          path,
          Paint()
            ..color = line
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2.5
            ..strokeJoin = StrokeJoin.round);
    }
    for (var i = 0; i < v.length; i++) {
      canvas.drawCircle(pt(i), i == v.length - 1 ? 4 : 2.5, Paint()..color = line);
    }
  }

  @override
  bool shouldRepaint(_SparkPainter old) => old.v != v || old.line != line;
}

// ---------- self-assessment card ----------

Future<void> openAssessment(
    BuildContext context, SharedPreferences prefs, SelfAssessment a) {
  return Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => RatingCheckPage(
          prefs: prefs,
          title: a.title,
          intro: a.intro,
          items: a.items,
          tips: a.tips,
          histKey: a.histKey)));
}

class AssessmentCard extends StatelessWidget {
  final SelfAssessment a;
  final SharedPreferences prefs;
  final VoidCallback onChanged;
  final bool showSection;
  const AssessmentCard(
      {super.key,
      required this.a,
      required this.prefs,
      required this.onChanged,
      this.showSection = false});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final hist = checkHistory(prefs, a.histKey);
    final last = hist.isEmpty ? null : hist.last;
    final first = hist.isEmpty ? null : hist.first;
    String status;
    Color? statusColor = scheme.onSurfaceVariant;
    if (last == null) {
      status = '${a.items.length} statements · not taken yet';
    } else {
      status = 'Latest ${_pct(last.pct)}% on ${_date(last.when)}';
      if (hist.length > 1) {
        final d = _pct(last.pct) - _pct(first!.pct);
        status += d == 0 ? ' · same as first' : ' · ${d > 0 ? '+' : ''}$d since first';
        if (d != 0) statusColor = d > 0 ? scheme.primary : scheme.error;
      }
    }

    // Item insights from the latest result that has per-item scores.
    final withItems = hist.where((h) => h.items != null && h.items!.length == a.items.length).toList();
    List<Widget> insights = [];
    if (withItems.isNotEmpty) {
      final latest = withItems.last.items!;
      final order = [for (var i = 0; i < latest.length; i++) i]
        ..sort((x, y) => latest[y].compareTo(latest[x]));
      final strong = order.first;
      final weak = order.last;
      insights.add(Text('Strongest: ${a.items[strong][0]} (${latest[strong]}/5)',
          style: const TextStyle(fontSize: 14)));
      insights.add(Text('Needs work: ${a.items[weak][0]} (${latest[weak]}/5). ${a.tips[a.items[weak][0]] ?? ''}',
          style: const TextStyle(fontSize: 14)));
      if (withItems.length > 1) {
        final firstItems = withItems.first.items!;
        var best = -1, bestGain = 0;
        for (var i = 0; i < latest.length; i++) {
          final gain = latest[i] - firstItems[i];
          if (gain > bestGain) {
            bestGain = gain;
            best = i;
          }
        }
        if (best >= 0) {
          insights.add(Text('Most improved: ${a.items[best][0]} (+$bestGain)',
              style: TextStyle(fontSize: 14, color: scheme.primary)));
        }
      }
    }

    return Card(
      elevation: 0,
      margin: const EdgeInsets.symmetric(vertical: 6),
      color: scheme.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              Icon(Icons.fact_check_outlined, color: scheme.primary),
              const SizedBox(width: 8),
              Expanded(
                child: Text(showSection ? '${a.section} · ${a.title}' : a.title,
                    style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
              ),
              if (last != null)
                Text('${_pct(last.pct)}%',
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: scheme.primary)),
            ]),
            const SizedBox(height: 4),
            Text(a.blurb),
            const SizedBox(height: 4),
            Text(status, style: TextStyle(fontSize: 13, color: statusColor)),
            if (hist.length > 1) ...[
              const SizedBox(height: 8),
              Sparkline([for (final h in hist.length > 12 ? hist.sublist(hist.length - 12) : hist) h.pct]),
            ],
            if (insights.isNotEmpty) ...[
              const SizedBox(height: 8),
              ...insights.map((w) =>
                  Padding(padding: const EdgeInsets.only(top: 2), child: w)),
            ],
            const SizedBox(height: 10),
            FilledButton.tonalIcon(
              onPressed: () async {
                await openAssessment(context, prefs, a);
                onChanged();
              },
              icon: Icon(last == null ? Icons.play_arrow : Icons.refresh),
              label: Text(last == null ? 'Take self-check' : 'Retake self-check'),
            ),
          ],
        ),
      ),
    );
  }
}

/// The self-check block shown at the top of each section's Test tab.
List<Widget> selfCheckBlock(BuildContext context, String section,
    SharedPreferences prefs, VoidCallback onChanged,
    {List<Widget> extra = const []}) {
  final list = assessmentsFor(section);
  return [
    Padding(
      padding: const EdgeInsets.only(top: 4, bottom: 4),
      child: Text('Self-checks',
          style: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(fontWeight: FontWeight.w700)),
    ),
    Text(
        'Rate yourself honestly, then retake every few weeks. Your scores are saved so you can see what is improving. All results are in Progress (the chart icon at the top).',
        style: TextStyle(
            fontSize: 14, color: Theme.of(context).colorScheme.onSurfaceVariant)),
    for (final a in list)
      AssessmentCard(a: a, prefs: prefs, onChanged: onChanged),
    ...extra,
    const SizedBox(height: 8),
    Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 4),
      child: Text('Quizzes',
          style: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(fontWeight: FontWeight.w700)),
    ),
  ];
}

/// App-bar button that opens Progress.
Widget progressAction(BuildContext context, {VoidCallback? onReturn}) => IconButton(
      tooltip: 'Progress',
      icon: const Icon(Icons.insights),
      onPressed: () async {
        await Navigator.of(context)
            .push(MaterialPageRoute(builder: (_) => const ProgressPage()));
        onReturn?.call();
      },
    );

// ---------- Progress page ----------

class _Section {
  final String name;
  final IconData icon;
  final bool Function(QuizSet) quizzes;
  final List<Module> modules;
  const _Section(this.name, this.icon, this.quizzes, this.modules);
}

final _sections = [
  _Section('People', Icons.groups_outlined,
      (q) => !q.id.startsWith('r_') && !q.id.startsWith('rp_') && !q.id.startsWith('sp_'),
      modules),
  _Section('Repair', Icons.healing_outlined, (q) => q.id.startsWith('rp_'), repairModules),
  _Section('Speak', Icons.record_voice_over_outlined, (q) => q.id.startsWith('sp_'),
      speakModules),
];

class ProgressPage extends StatefulWidget {
  const ProgressPage({super.key});
  @override
  State<ProgressPage> createState() => _ProgressPageState();
}

class _ProgressPageState extends State<ProgressPage> {
  SharedPreferences? _p;
  String _filter = 'All';

  @override
  void initState() {
    super.initState();
    SharedPreferences.getInstance().then((p) {
      if (mounted) setState(() => _p = p);
    });
  }

  Widget _heading(String text) => Padding(
        padding: const EdgeInsets.only(top: 22, bottom: 8),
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
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start, children: children),
        ),
      );

  Widget _stat(String value, String label) {
    final scheme = Theme.of(context).colorScheme;
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        margin: const EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          color: scheme.primaryContainer,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(children: [
          Text(value,
              style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: scheme.onPrimaryContainer)),
          const SizedBox(height: 2),
          Text(label,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: scheme.onPrimaryContainer)),
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = _p;
    final scheme = Theme.of(context).colorScheme;
    if (p == null) {
      return Scaffold(
          appBar: AppBar(title: const Text('Progress')),
          body: const Center(child: CircularProgressIndicator()));
    }

    // Overview numbers
    final checksTaken =
        selfAssessments.fold<int>(0, (a, s) => a + checkHistory(p, s.histKey).length);
    final allAttempts = <Attempt>[];
    for (final q in quizSets) {
      allAttempts.addAll(quizHistory(p, q.id));
    }
    allAttempts.sort((a, b) => a.when.compareTo(b.when));
    final done = (p.getStringList(lessonsDoneKey) ?? const <String>[]).toSet();
    final speakDays = _days(p, 'speak_full_days');

    final shown = _filter == 'All'
        ? _sections
        : _sections.where((s) => s.name == _filter).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Progress')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 48),
            children: [
              Row(children: [
                _stat('${done.length}', 'lessons done'),
                _stat('${allAttempts.length}', 'quizzes taken'),
                _stat('$checksTaken', 'self-checks'),
              ]),
              const SizedBox(height: 12),
              Wrap(spacing: 8, runSpacing: 4, children: [
                for (final f in ['All', ..._sections.map((s) => s.name)])
                  ChoiceChip(
                    label: Text(f),
                    selected: _filter == f,
                    onSelected: (_) => setState(() => _filter = f),
                  ),
              ]),

              // Self-checks
              _heading('Self-checks over time'),
              for (final s in shown)
                for (final a in assessmentsFor(s.name))
                  AssessmentCard(
                      a: a,
                      prefs: p,
                      showSection: _filter == 'All',
                      onChanged: () => setState(() {})),

              // Quizzes
              _heading('Quiz scores'),
              for (final s in shown)
                Builder(builder: (_) {
                  final sets = quizSets.where(s.quizzes).toList();
                  final attempts = <Attempt>[];
                  var taken = 0;
                  var latestSum = 0.0;
                  for (final q in sets) {
                    final h = quizHistory(p, q.id);
                    if (h.isEmpty) continue;
                    taken++;
                    latestSum += h.last.score / max(1, h.last.total);
                    attempts.addAll(h);
                  }
                  attempts.sort((a, b) => a.when.compareTo(b.when));
                  final vals = [for (final a in attempts) a.score / max(1, a.total)];
                  return _card([
                    Row(children: [
                      Icon(s.icon, color: scheme.primary),
                      const SizedBox(width: 8),
                      Expanded(
                          child: Text(s.name,
                              style: const TextStyle(
                                  fontSize: 17, fontWeight: FontWeight.w700))),
                      if (taken > 0)
                        Text('${_pct(latestSum / taken)}% avg',
                            style: TextStyle(
                                fontWeight: FontWeight.w700, color: scheme.primary)),
                    ]),
                    const SizedBox(height: 4),
                    Text(
                        taken == 0
                            ? 'No quizzes taken yet · ${sets.length} available'
                            : '$taken of ${sets.length} quizzes taken · ${attempts.length} attempts',
                        style: TextStyle(fontSize: 13, color: scheme.onSurfaceVariant)),
                    if (vals.length > 1) ...[
                      const SizedBox(height: 8),
                      Sparkline(vals.length > 20 ? vals.sublist(vals.length - 20) : vals),
                    ],
                  ]);
                }),

              // Courses
              _heading('Courses'),
              _card([
                for (final s in shown)
                  Builder(builder: (_) {
                    final idx = [for (final m in s.modules) ...lessonIndexes(m)];
                    final d = idx.where((i) => done.contains('$i')).length;
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(children: [
                            Expanded(
                                child: Text(s.name,
                                    style: const TextStyle(fontWeight: FontWeight.w600))),
                            Text('$d / ${idx.length}'),
                          ]),
                          const SizedBox(height: 4),
                          LinearProgressIndicator(
                              value: idx.isEmpty ? 0 : d / idx.length,
                              borderRadius: BorderRadius.circular(4)),
                        ],
                      ),
                    );
                  }),
              ]),

              // Habits
              if (_filter == 'All' || _filter == 'Speak') ...[
                _heading('Habits, last 30 days'),
                _card([
                  _habitRow('Speak drills', _daysInLast(speakDays, 30)),
                ]),
              ],

              // Speaking
              if (_filter == 'All' || _filter == 'Speak')
                Builder(builder: (_) {
                  final talks = (p.getStringList('speak_talks') ?? const <String>[])
                      .map((t) => t.split('|'))
                      .where((x) => x.length > 2)
                      .toList();
                  if (talks.isEmpty) return const SizedBox.shrink();
                  final perMin = [
                    for (final t in talks)
                      (int.tryParse(t[2]) ?? 0) * 60 / max(1, int.tryParse(t[1]) ?? 1)
                  ];
                  final top = perMin.reduce(max);
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _heading('Filler words per minute'),
                      _card([
                        Text(
                            'Latest ${perMin.last.toStringAsFixed(1)}/min · first ${perMin.first.toStringAsFixed(1)}/min · ${talks.length} talks. Lower is better.',
                            style: TextStyle(fontSize: 13, color: scheme.onSurfaceVariant)),
                        if (perMin.length > 1) ...[
                          const SizedBox(height: 8),
                          Sparkline([
                            for (final v in perMin.length > 20
                                ? perMin.sublist(perMin.length - 20)
                                : perMin)
                              top == 0 ? 0.0 : v / top
                          ]),
                        ],
                      ]),
                    ],
                  );
                }),
              const SizedBox(height: 16),
              Text(
                  'Everything here is stored only on this device. Retake self-checks every two to four weeks for a useful trend.',
                  style: TextStyle(fontSize: 13, color: scheme.onSurfaceVariant)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _habitRow(String name, int days) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              Expanded(
                  child: Text(name, style: const TextStyle(fontWeight: FontWeight.w600))),
              Text('$days of 30 days'),
            ]),
            const SizedBox(height: 4),
            LinearProgressIndicator(
                value: days / 30, borderRadius: BorderRadius.circular(4)),
          ],
        ),
      );
}
