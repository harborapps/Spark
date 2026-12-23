import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'quiz_content.dart';

String quizBestKey(String id) => 'quiz_best_$id';
String quizHistKey(String id) => 'quiz_hist_$id';

class Attempt {
  final DateTime when;
  final int score;
  final int total;
  const Attempt(this.when, this.score, this.total);
}

/// Every saved attempt for a quiz, oldest first.
List<Attempt> quizHistory(SharedPreferences? p, String id) {
  final raw = p?.getStringList(quizHistKey(id)) ?? [];
  final out = <Attempt>[];
  for (final r in raw) {
    final parts = r.split('|');
    if (parts.length != 3) continue;
    final d = DateTime.tryParse(parts[0]);
    final s = int.tryParse(parts[1]);
    final t = int.tryParse(parts[2]);
    if (d != null && s != null && t != null) out.add(Attempt(d, s, t));
  }
  return out;
}

String fmtDate(DateTime d) {
  const m = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
  final h = d.hour % 12 == 0 ? 12 : d.hour % 12;
  final min = d.minute.toString().padLeft(2, '0');
  return '${m[d.month - 1]} ${d.day}, $h:$min ${d.hour < 12 ? 'am' : 'pm'}';
}

/// True if this quiz was already taken today (one attempt per day).
bool takenToday(SharedPreferences? p, String id) {
  final h = quizHistory(p, id);
  if (h.isEmpty) return false;
  final a = h.last.when, n = DateTime.now();
  return a.year == n.year && a.month == n.month && a.day == n.day;
}

String pctOf(int s, int t) => t == 0 ? '0%' : '${(s / t * 100).round()}%';

/// Newest-first list of attempts, each with its change from the one before.
Widget attemptList(BuildContext context, List<Attempt> hist, {int max = 20}) {
  final scheme = Theme.of(context).colorScheme;
  final rows = <Widget>[];
  for (var i = hist.length - 1; i >= 0 && rows.length < max; i--) {
    final a = hist[i];
    String change = 'first try';
    Color? c = scheme.onSurfaceVariant;
    if (i > 0) {
      final prev = hist[i - 1];
      final d = (a.score / a.total * 100).round() - (prev.score / prev.total * 100).round();
      change = d > 0 ? '+$d pts' : d < 0 ? '$d pts' : 'same';
      c = d > 0 ? scheme.primary : d < 0 ? scheme.error : scheme.onSurfaceVariant;
    }
    rows.add(ListTile(
      contentPadding: EdgeInsets.zero,
      dense: true,
      title: Text('${a.score} / ${a.total}  (${pctOf(a.score, a.total)})',
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
      subtitle: Text(fmtDate(a.when)),
      trailing: Text(change, style: TextStyle(color: c, fontWeight: FontWeight.w600)),
    ));
  }
  return Column(children: rows);
}

/// Opens a quiz full screen. Calls [onDone] after it closes so scores refresh.
Future<void> openQuiz(BuildContext context, QuizSet set, {VoidCallback? onDone}) async {
  await Navigator.of(context).push(
    MaterialPageRoute(builder: (_) => QuizPage(set: set)),
  );
  onDone?.call();
}

class QuizPage extends StatefulWidget {
  final QuizSet set;
  const QuizPage({super.key, required this.set});
  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  final _rng = Random();
  late List<QuizQ> _order;
  late List<String> _options;
  int _i = 0;
  int _score = 0;
  String? _picked;
  bool _finished = false;
  int _best = 0;
  List<Attempt> _hist = [];

  @override
  void initState() {
    super.initState();
    _start();
    SharedPreferences.getInstance().then((p) {
      if (mounted) {
        setState(() {
          _best = p.getInt(quizBestKey(widget.set.id)) ?? 0;
          _hist = quizHistory(p, widget.set.id);
        });
      }
    });
  }

  void _start() {
    _order = [...widget.set.questions]..shuffle(_rng);
    _i = 0;
    _score = 0;
    _finished = false;
    _load();
  }

  void _load() {
    final q = _order[_i];
    _options = [q.correct, ...q.wrong]..shuffle(_rng);
    _picked = null;
  }

  void _pick(String option) {
    if (_picked != null) return;
    setState(() {
      _picked = option;
      if (option == _order[_i].correct) _score++;
    });
  }

  Future<void> _next() async {
    if (_i + 1 < _order.length) {
      setState(() {
        _i++;
        _load();
      });
      return;
    }
    final p = await SharedPreferences.getInstance();
    final prev = p.getInt(quizBestKey(widget.set.id)) ?? 0;
    if (_score > prev) await p.setInt(quizBestKey(widget.set.id), _score);
    final raw = p.getStringList(quizHistKey(widget.set.id)) ?? [];
    raw.add('${DateTime.now().toIso8601String()}|$_score|${_order.length}');
    if (raw.length > 100) raw.removeRange(0, raw.length - 100);
    await p.setStringList(quizHistKey(widget.set.id), raw);
    if (!mounted) return;
    setState(() {
      _hist = quizHistory(p, widget.set.id);
      _best = max(prev, _score);
      _finished = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Quiz · ${widget.set.title}')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: _finished ? _results(context) : _question(context),
          ),
        ),
      ),
    );
  }

  Widget _question(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final q = _order[_i];
    final answered = _picked != null;
    final right = _picked == q.correct;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
      children: [
        LinearProgressIndicator(
          value: (_i + (answered ? 1 : 0)) / _order.length,
          borderRadius: BorderRadius.circular(4),
        ),
        const SizedBox(height: 8),
        Text('Question ${_i + 1} of ${_order.length}',
            style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 12),
        Text(q.prompt,
            style: Theme.of(context)
                .textTheme
                .titleLarge
                ?.copyWith(fontWeight: FontWeight.w700, height: 1.3)),
        const SizedBox(height: 16),
        for (final o in _options) ...[
          _option(context, o, q),
          const SizedBox(height: 8),
        ],
        if (answered) ...[
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: right ? scheme.primaryContainer : scheme.errorContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(right ? 'Right.' : 'Not quite.',
                    style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: right
                            ? scheme.onPrimaryContainer
                            : scheme.onErrorContainer)),
                const SizedBox(height: 4),
                Text(q.explain,
                    style: TextStyle(
                        color: right
                            ? scheme.onPrimaryContainer
                            : scheme.onErrorContainer)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          FilledButton(
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
            onPressed: _next,
            child: Text(_i + 1 < _order.length ? 'Next' : 'See score'),
          ),
        ],
      ],
    );
  }

  Widget _option(BuildContext context, String o, QuizQ q) {
    final scheme = Theme.of(context).colorScheme;
    final answered = _picked != null;
    final isCorrect = o == q.correct;
    final isPicked = o == _picked;
    Color? bg;
    Color? fg;
    IconData? icon;
    if (answered && isCorrect) {
      bg = scheme.primaryContainer;
      fg = scheme.onPrimaryContainer;
      icon = Icons.check_circle;
    } else if (answered && isPicked) {
      bg = scheme.errorContainer;
      fg = scheme.onErrorContainer;
      icon = Icons.cancel;
    }
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size.fromHeight(56),
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        backgroundColor: bg,
        foregroundColor: fg ?? scheme.onSurface,
        disabledForegroundColor: fg ?? scheme.onSurface.withValues(alpha: 0.6),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      onPressed: answered ? null : () => _pick(o),
      child: Row(
        children: [
          Expanded(
              child: Text(o, style: const TextStyle(fontSize: 16, height: 1.35))),
          if (icon != null) ...[
            const SizedBox(width: 8),
            Icon(icon, color: fg),
          ],
        ],
      ),
    );
  }

  Widget _results(BuildContext context) {
    final total = _order.length;
    final pct = (_score / total * 100).round();
    final msg = pct == 100
        ? 'Perfect. You know this section cold.'
        : pct >= 70
            ? 'Solid. Review the ones you missed and try again.'
            : 'Worth another read of this section, then retake it.';
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        const SizedBox(height: 24),
        Text('$_score / $total',
            textAlign: TextAlign.center,
            style: Theme.of(context)
                .textTheme
                .displayMedium
                ?.copyWith(fontWeight: FontWeight.w800)),
        const SizedBox(height: 8),
        Text(msg,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Text(_compare(total),
            textAlign: TextAlign.center,
            style: Theme.of(context)
                .textTheme
                .bodyLarge
                ?.copyWith(fontWeight: FontWeight.w600)),
        const SizedBox(height: 4),
        Text('Best: $_best / $total · ${_hist.length} attempt${_hist.length == 1 ? '' : 's'}',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 32),
        FilledButton.icon(
          style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
          onPressed: null,
          icon: const Icon(Icons.lock_clock),
          label: const Text('Retake opens tomorrow'),
        ),
        const SizedBox(height: 8),
        OutlinedButton(
          style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(52)),
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Done'),
        ),
        if (_hist.isNotEmpty) ...[
          const SizedBox(height: 28),
          Text('Your attempts',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.w700)),
          attemptList(context, _hist),
        ],
      ],
    );
  }

  String _compare(int total) {
    if (_hist.length < 2) return 'First attempt saved.';
    final prev = _hist[_hist.length - 2];
    final d = (_score / total * 100).round() - (prev.score / prev.total * 100).round();
    final was = 'Last time ${prev.score}/${prev.total}, now $_score/$total';
    if (d > 0) return '$was: up $d point${d == 1 ? "" : "s"}.';
    if (d < 0) return '$was: down ${-d} point${d == -1 ? "" : "s"}.';
    return '$was: same as before.';
  }
}
