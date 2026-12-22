import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import 'ideas.dart';
import 'course.dart';
import 'course_content.dart';
import 'program_content.dart';
import 'quiz.dart';
import 'assessments.dart';
import 'progress.dart';
import 'quiz_content.dart';
import 'attachment.dart';
import 'people_tools.dart';
import 'scroll_tabs.dart';

/// Shows a random Spark idea from [where] in a bottom sheet, with Copy and Another.
void showSparkSheet(BuildContext context, String title, bool Function(Idea) where) {
  final pool = allIdeas.where(where).toList();
  if (pool.isEmpty) return;
  final rng = Random();
  var idea = pool[rng.nextInt(pool.length)];
  var copied = false;
  showModalBottomSheet(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setSheet) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(title,
                  style: Theme.of(ctx).textTheme.titleSmall?.copyWith(
                      color: Theme.of(ctx).colorScheme.primary,
                      fontWeight: FontWeight.w700)),
              const SizedBox(height: 12),
              Text(idea.text,
                  style: Theme.of(ctx)
                      .textTheme
                      .headlineSmall
                      ?.copyWith(height: 1.35)),
              if (idea.kind == IdeaKind.hook) ...[
                const SizedBox(height: 12),
                Text(hookGuardrail, style: Theme.of(ctx).textTheme.bodySmall),
              ],
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                          minimumSize: const Size.fromHeight(48)),
                      onPressed: () {
                        Clipboard.setData(ClipboardData(text: idea.text));
                        setSheet(() => copied = true);
                      },
                      icon: Icon(copied ? Icons.check : Icons.copy),
                      label: Text(copied ? 'Copied' : 'Copy'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: FilledButton.icon(
                      style: FilledButton.styleFrom(
                          minimumSize: const Size.fromHeight(48)),
                      onPressed: () {
                        var n = idea;
                        if (pool.length > 1) {
                          while (n.id == idea.id) {
                            n = pool[rng.nextInt(pool.length)];
                          }
                        }
                        setSheet(() {
                          idea = n;
                          copied = false;
                        });
                      },
                      icon: const Icon(Icons.shuffle),
                      label: const Text('Another'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class ProgramPage extends StatefulWidget {
  const ProgramPage({super.key});
  @override
  State<ProgramPage> createState() => _ProgramPageState();
}

class _ProgramPageState extends State<ProgramPage> {
  SharedPreferences? _p;
  int _week = 1;

  static const _tabs = [
    'Start',
    'Foundations',
    'Social',
    'Visibility',
    'Invitations',
    'Track',
    'Learn',
    'Test',
  ];

  @override
  void initState() {
    super.initState();
    SharedPreferences.getInstance().then((p) {
      if (!mounted) return;
      setState(() {
        _p = p;
        _week = p.getInt('prog_wk') ?? 1;
      });
    });
  }

  // ---------- storage helpers ----------

  Set<String> _set(String key) => (_p?.getStringList(key) ?? []).toSet();

  void _toggle(String key, String id, bool on) {
    final s = _set(key);
    on ? s.add(id) : s.remove(id);
    _p?.setStringList(key, s.toList());
    setState(() {});
  }

  String get _today {
    final d = DateTime.now();
    String two(int n) => n.toString().padLeft(2, '0');
    return '${d.year}-${two(d.month)}-${two(d.day)}';
  }

  Map<String, String> _score(int week) {
    final raw = _p?.getString('prog_score_$week');
    if (raw == null) return {};
    try {
      return Map<String, String>.from(jsonDecode(raw) as Map);
    } catch (_) {
      return {};
    }
  }

  void _saveScore(int week, String field, String value) {
    final m = _score(week);
    if (value.isEmpty) {
      m.remove(field);
    } else {
      m[field] = value;
    }
    _p?.setString('prog_score_$week', jsonEncode(m));
  }

  // ---------- roadmap progress ----------

  List<(String, RoadStep, int)> get _allSteps => [
        for (var pi = 0; pi < phases.length; pi++)
          for (var si = 0; si < phases[pi].steps.length; si++)
            ('${pi}_$si', phases[pi].steps[si], pi),
      ];

  // ---------- small building blocks ----------

  Widget _heading(String text) => Padding(
        padding: const EdgeInsets.only(top: 20, bottom: 8),
        child: Text(text,
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.w700)),
      );

  Widget _para(String text) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Text(text, style: const TextStyle(fontSize: 16, height: 1.45)),
      );

  Widget _list(List<String> items, {bool numbered = false}) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < items.length; i++)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 24,
                    child: Text(numbered ? '${i + 1}.' : '•',
                        style: const TextStyle(fontSize: 16)),
                  ),
                  Expanded(
                    child: Text(items[i],
                        style: const TextStyle(fontSize: 16, height: 1.45)),
                  ),
                ],
              ),
            ),
        ],
      );

  Widget _why(Why w) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      margin: const EdgeInsets.only(top: 8, bottom: 4),
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHigh,
        border: Border(left: BorderSide(color: scheme.primary, width: 3)),
        borderRadius: const BorderRadius.horizontal(right: Radius.circular(12)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(w.title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          for (final l in w.lines)
            Padding(
              padding: const EdgeInsets.only(top: 6, bottom: 4),
              child: Text(l, style: const TextStyle(fontSize: 15, height: 1.45)),
            ),
        ],
      ),
    );
  }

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

  Widget _check(String key, String id, String text, {String? sub}) {
    final on = _set(key).contains(id);
    final muted = Theme.of(context).colorScheme.onSurfaceVariant;
    return CheckboxListTile(
      contentPadding: EdgeInsets.zero,
      controlAffinity: ListTileControlAffinity.leading,
      value: on,
      onChanged: (v) => _toggle(key, id, v ?? false),
      title: Text(text,
          style: TextStyle(
              decoration: on ? TextDecoration.lineThrough : null,
              color: on ? muted : null)),
      subtitle: sub == null ? null : Text(sub),
    );
  }

  Widget _spark(String label, String title, bool Function(Idea) where) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: OutlinedButton.icon(
          style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(48),
              alignment: Alignment.centerLeft),
          onPressed: () => showSparkSheet(context, title, where),
          icon: const Icon(Icons.bolt),
          label: Text(label),
        ),
      );

  Widget _page(List<Widget> children, {int? quizTab}) {
    final set = quizTab == null
        ? null
        : quizSets.where((q) => q.tab == quizTab).firstOrNull;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 680),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 48),
          children: [
            ...children,
            if (set != null) ...[
              const SizedBox(height: 20),
              FilledButton.tonalIcon(
                style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(52)),
                onPressed: takenToday(_p, set.id)
                    ? null
                    : () => openQuiz(context, set, onDone: () => setState(() {})),
                icon: Icon(takenToday(_p, set.id)
                    ? Icons.lock_clock
                    : Icons.quiz_outlined),
                label: Text(quizHistory(_p, set.id).isEmpty
                    ? 'Test yourself: ${set.questions.length} questions'
                    : takenToday(_p, set.id)
                        ? 'Quiz done today (${quizHistory(_p, set.id).last.score}/${set.questions.length}) · retake tomorrow'
                        : 'Retake quiz (last ${quizHistory(_p, set.id).last.score}/${set.questions.length})'),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _quizzes() {
    final scheme = Theme.of(context).colorScheme;
    return _page([
      ...selfCheckBlock(context, 'People', _p!, () => setState(() {})),
      attachmentCheckCard(context, _p!, () => setState(() {})),
      _para('Four answers per question; the wrong ones are usually the opposite of the right one. Each quiz can be taken once a day. Questions and answers shuffle every time, and every score is saved so you can compare.'),
      for (final q in quizSets.where((q) => !q.id.startsWith('r_') && !q.id.startsWith('rp_') && !q.id.startsWith('sp_')))
        Builder(builder: (ctx) {
          final hist = quizHistory(_p, q.id);
          final n = q.questions.length;
          String line;
          Color? lineColor = scheme.onSurfaceVariant;
          if (hist.isEmpty) {
            line = '$n questions · not taken yet';
          } else {
            final last = hist.last;
            final best = _p?.getInt(quizBestKey(q.id)) ?? last.score;
            line = 'Last ${last.score}/$n · best $best/$n · ${hist.length} attempt${hist.length == 1 ? '' : 's'}';
            if (hist.length > 1) {
              final prev = hist[hist.length - 2];
              final d = (last.score / last.total * 100).round() -
                  (prev.score / prev.total * 100).round();
              if (d != 0) {
                line += d > 0 ? ' · up $d' : ' · down ${-d}';
                lineColor = d > 0 ? scheme.primary : scheme.error;
              }
            }
          }
          return _card([
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(q.title,
                          style: const TextStyle(
                              fontSize: 17, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 2),
                      Text(line, style: TextStyle(color: lineColor)),
                    ],
                  ),
                ),
                FilledButton(
                  onPressed: takenToday(_p, q.id)
                      ? null
                      : () => openQuiz(context, q, onDone: () => setState(() {})),
                  child: Text(hist.isEmpty
                      ? 'Start'
                      : takenToday(_p, q.id)
                          ? 'Tomorrow'
                          : 'Retake'),
                ),
              ],
            ),
            if (hist.isNotEmpty)
              Theme(
                data: Theme.of(ctx).copyWith(dividerColor: Colors.transparent),
                child: ExpansionTile(
                  tilePadding: EdgeInsets.zero,
                  childrenPadding: EdgeInsets.zero,
                  title: const Text('Score history', style: TextStyle(fontSize: 15)),
                  children: [attemptList(ctx, hist)],
                ),
              ),
          ]);
        }),
    ]);
  }


  // ---------- tabs ----------

  /// "Where are you now?" card at the top of the Start tab.
  Widget _startHere() {
    final scheme = Theme.of(context).colorScheme;
    final checks = assessmentsFor('People');
    final results = {for (final a in checks) a.id: checkHistory(_p, a.histKey)};
    final anyTaken = results.values.any((h) => h.isNotEmpty);
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 8),
      color: anyTaken ? scheme.surfaceContainerLow : scheme.tertiaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              Icon(anyTaken ? Icons.insights : Icons.flag_circle_outlined,
                  color: anyTaken ? scheme.primary : scheme.onTertiaryContainer),
              const SizedBox(width: 8),
              Expanded(
                child: Text(anyTaken ? 'Where you are now' : 'Start here: where are you now?',
                    style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: anyTaken ? null : scheme.onTertiaryContainer)),
              ),
            ]),
            const SizedBox(height: 4),
            Text(
                anyTaken
                    ? 'Retake these every few weeks to see what is changing.'
                    : 'Two quick self-checks, about two minutes each. They give you a baseline to compare against as you work through the program.',
                style: TextStyle(color: anyTaken ? scheme.onSurfaceVariant : scheme.onTertiaryContainer)),
            const SizedBox(height: 10),
            for (final a in checks)
              Builder(builder: (_) {
                final h = results[a.id]!;
                final label = h.isEmpty
                    ? 'Take: ${a.title}'
                    : '${a.title} · ${(h.last.pct * 100).round()}%${h.length > 1 ? ' (${((h.last.pct - h.first.pct) * 100).round() >= 0 ? '+' : ''}${((h.last.pct - h.first.pct) * 100).round()})' : ''}';
                return Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: SizedBox(
                    width: double.infinity,
                    child: h.isEmpty
                        ? FilledButton.icon(
                            onPressed: () async {
                              await openAssessment(context, _p!, a);
                              setState(() {});
                            },
                            icon: const Icon(Icons.play_arrow),
                            label: Text(label),
                          )
                        : FilledButton.tonalIcon(
                            onPressed: () async {
                              await openAssessment(context, _p!, a);
                              setState(() {});
                            },
                            icon: const Icon(Icons.refresh),
                            label: Text(label),
                          ),
                  ),
                );
              }),
          ],
        ),
      ),
    );
  }

  Widget _start(BuildContext tabCtx) {
    final steps = _allSteps;
    final done = _set('prog_road');
    final count = steps.where((s) => done.contains(s.$1)).length;
    final next = steps.where((s) => !done.contains(s.$1)).firstOrNull;
    final scheme = Theme.of(context).colorScheme;
    return _page([
      _startHere(),
      _card([
        Row(
          children: [
            SizedBox(
              width: 120,
              height: 120,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  CircularProgressIndicator(
                    value: steps.isEmpty ? 0 : count / steps.length,
                    strokeWidth: 10,
                    backgroundColor: scheme.surfaceContainerHighest,
                  ),
                  Center(
                    child: Text('$count\nof ${steps.length}',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.w700)),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    next == null
                        ? 'All 12 weeks done'
                        : '${phases[next.$3].name} · Week ${next.$2.week}',
                    style: TextStyle(
                        color: scheme.primary, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    next == null
                        ? 'Run your review and set the next 12 weeks.'
                        : next.$2.text,
                    style: const TextStyle(
                        fontSize: 17, fontWeight: FontWeight.w600, height: 1.3),
                  ),
                  const SizedBox(height: 10),
                  FilledButton(
                    onPressed: () => DefaultTabController.of(tabCtx).animateTo(5),
                    child: const Text('Open the 12 weeks'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ]),
      _para(programIntro),
      _heading('How it works'),
      _list([for (final e in programEngines) '${e[0]}: ${e[1]}'], numbered: true),
      _why(const Why('One rule', [programRule])),
      const SizedBox(height: 8),
      _spark('Spark something for today', 'Something for today',
          (i) => i.kind == IdeaKind.grow),
    ], quizTab: 0);
  }

  Widget _foundations() {
    final key = 'prog_daily_$_today';
    return _page([
      _para('How you live every day is what people are drawn to. Keep it consistent and boring.'),
      _why(foundationsWhy),
      _heading('Standards'),
      for (final a in foundationAreas)
        _card([
          Text(a[0], style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
          const SizedBox(height: 4),
          Text(a[1], style: const TextStyle(fontSize: 15)),
          const SizedBox(height: 2),
          Text(a[2],
              style: TextStyle(
                  fontSize: 14,
                  color: Theme.of(context).colorScheme.onSurfaceVariant)),
        ]),
      _heading('Daily non-negotiables (pick 4)'),
      for (var i = 0; i < dailyHabits.length; i++)
        _check(key, '$i', dailyHabits[i].text, sub: dailyHabits[i].why),
      Text('Ticks reset each day.',
          style: Theme.of(context).textTheme.bodySmall),
      const SizedBox(height: 8),
      _spark('Spark a Physical action', 'Physical',
          (i) => i.kind == IdeaKind.grow && i.tag == 'Physical'),
      _spark('Spark a habit from any life area', 'Grow',
          (i) => i.kind == IdeaKind.grow),
    ], quizTab: 1);
  }

  Widget _social() => _page([
        _para('Seeing the same people every week beats meeting strangers once. Pick three regulars and keep going for 12 weeks.'),
        _why(socialWhy),
        _heading('Pick one from each'),
        for (final r in regularOptions)
          _card([
            Text(r[0], style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
            const SizedBox(height: 4),
            Text(r[1], style: const TextStyle(fontSize: 15)),
          ]),
        _para('A maker space, hackathon or tech meetup fits your hardware and app projects naturally.'),
        _heading('Rules for the regulars'),
        _list(regularRules),
        _spark('Spark a Social action', 'Social',
            (i) => i.kind == IdeaKind.grow && i.tag == 'Social'),
        _spark('Spark a conversation starter', 'Conversation',
            (i) => i.kind == IdeaKind.create && i.tag == 'Conversation'),
        _heading('Host once a month'),
        _para(hostingText),
        _spark('Spark an event idea', 'Plans',
            (i) => i.kind == IdeaKind.create && i.tag == 'Plans'),
        _heading('Friend network'),
        _para(friendNetworkText),
      ], quizTab: 2);

  Widget _visibility() => _page([
        _para('One honest profile, about 20 minutes a week. Women who reach out get to see your real life first.'),
        _why(visibilityWhy),
        _heading('One-time setup'),
        for (var i = 0; i < setupSteps.length; i++)
          _check('prog_setup', '$i', setupSteps[i]),
        _heading('Sunday 20-minute routine'),
        _list(sundayRoutine, numbered: true),
        _spark('Spark a hook for a post', 'Open-loop hook',
            (i) => i.kind == IdeaKind.hook),
        _spark('Spark a project worth posting', 'Project',
            (i) => i.kind == IdeaKind.create && i.tag == 'Project'),
        _heading('What to post'),
        for (final r in postShareAvoid)
          _card([
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Icon(Icons.check, size: 18),
              const SizedBox(width: 8),
              Expanded(child: Text(r[0])),
            ]),
            const SizedBox(height: 6),
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Icon(Icons.close, size: 18),
              const SizedBox(width: 8),
              Expanded(child: Text(r[1])),
            ]),
          ]),
        _para(storyReplyText),
      ], quizTab: 3);

  Widget _invitations() => _page([
        _para('Nothing turns into a date until someone asks. Invite her to something specific, and accept whatever answer you get.'),
        _why(invitationsWhy),
        _heading('The formula'),
        _para('Something you\'re doing + a specific time + an easy out.'),
        for (final e in inviteExamples)
          _card([
            Text('"$e"', style: const TextStyle(fontStyle: FontStyle.italic, fontSize: 15)),
          ]),
        _para('Group invites are a gentle first step. After one or two group hangs, ask her out one-on-one so your intent is clear.'),
        _spark('Spark a plan to invite her to', 'Plans',
            (i) => i.kind == IdeaKind.create && i.tag == 'Plans'),
        _heading('Values filter'),
        for (final v in valuesFilter)
          _card([
            Text(v[0], style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
            const SizedBox(height: 2),
            Text(v[1],
                style: TextStyle(
                    color: Theme.of(context).colorScheme.onSurfaceVariant)),
          ]),
        _heading('Conduct'),
        _list(conductRules),
      ], quizTab: 4);

  List<Widget> _roadmap() => [
        _para('Three phases: build the base, get known, then start inviting.'),
        for (var pi = 0; pi < phases.length; pi++) ...[
          _heading(phases[pi].name),
          for (var si = 0; si < phases[pi].steps.length; si++)
            _check('prog_road', '${pi}_$si',
                'Wk ${phases[pi].steps[si].week} · ${phases[pi].steps[si].text}'),
        ],
      ];

  List<Widget> _scorecard() {
    final data = _score(_week);
    return [
      _para('Fill this in every Sunday. Track effort, not outcomes: you control showing up, not who says yes.'),
      const SizedBox(height: 8),
      Wrap(
        spacing: 6,
        runSpacing: 6,
        children: [
          for (var w = 1; w <= 12; w++)
            ChoiceChip(
              label: Text('$w'),
              selected: _week == w,
              onSelected: (_) {
                _p?.setInt('prog_wk', w);
                setState(() => _week = w);
              },
            ),
        ],
      ),
      const SizedBox(height: 12),
      for (var i = 0; i < measures.length; i++)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(measures[i].name, style: const TextStyle(fontSize: 16)),
                    Text(measures[i].target,
                        style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              ),
              SizedBox(
                width: 84,
                child: TextFormField(
                  key: ValueKey('w$_week-m$i'),
                  initialValue: data['$i'] ?? '',
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  textAlign: TextAlign.right,
                  decoration: const InputDecoration(
                      border: OutlineInputBorder(), isDense: true),
                  onChanged: (v) => _saveScore(_week, '$i', v),
                ),
              ),
            ],
          ),
        ),
      _heading('Review'),
      _list(reviewQuestions, numbered: true),
      const SizedBox(height: 8),
      TextFormField(
        key: ValueKey('w$_week-notes'),
        initialValue: data['notes'] ?? '',
        minLines: 3,
        maxLines: 8,
        decoration: const InputDecoration(
            border: OutlineInputBorder(), hintText: 'Notes for this week'),
        onChanged: (v) => _saveScore(_week, 'notes', v),
      ),
    ];
  }

  List<Widget> _videos() {
    final watched = _set('prog_vids');
    final scheme = Theme.of(context).colorScheme;
    return [
      _para('The free masterclasses from the email, matched to the week where each one helps. Watch them alongside the program, not instead of it.'),
      for (var i = 0; i < videos.length; i++)
        _card([
          Text(videos[i].when,
              style: TextStyle(color: scheme.primary, fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          Text(videos[i].title,
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
          Text('Hosted by ${videos[i].host}',
              style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 6),
          Text(videos[i].note),
          Row(
            children: [
              TextButton.icon(
                onPressed: () => launchUrl(Uri.parse(videos[i].url),
                    mode: LaunchMode.externalApplication),
                icon: const Icon(Icons.play_circle_outline),
                label: const Text('Watch on YouTube'),
              ),
              const Spacer(),
              const Text('Watched'),
              Checkbox(
                value: watched.contains('$i'),
                onChanged: (v) => _toggle('prog_vids', '$i', v ?? false),
              ),
            ],
          ),
        ]),
      _why(const Why('About the "book a call" offer', [callNote])),
    ];
  }

  List<Widget> _course() {
    final done = _set(lessonsDoneKey);
    final scheme = Theme.of(context).colorScheme;
    final mine = [for (final m in modules) ...lessonIndexes(m)];
    final total = mine.length;
    final finished = mine.where((i) => done.contains('$i')).length;
    return [
      Text(courseName,
          style: Theme.of(context)
              .textTheme
              .titleLarge
              ?.copyWith(fontWeight: FontWeight.w700)),
      _para(courseIntro),
      _why(const Why('The rule', [coursePrinciple])),
      const SizedBox(height: 8),
      LinearProgressIndicator(
          value: total == 0 ? 0 : finished / total,
          borderRadius: BorderRadius.circular(4)),
      const SizedBox(height: 4),
      Text('$finished of $total lessons done · ${modules.length} modules',
          style: Theme.of(context).textTheme.bodySmall),
      const SizedBox(height: 8),
      for (var mi = 0; mi < modules.length; mi++)
        Builder(builder: (ctx) {
          final m = modules[mi];
          final idx = lessonIndexes(m);
          final d = idx.where((i) => done.contains('$i')).length;
          final quiz = quizFor(m);
          final hist = quiz == null ? <Attempt>[] : quizHistory(_p, quiz.id);
          final status = [
            '$d/${idx.length} lessons',
            if (quiz != null)
              hist.isEmpty
                  ? 'quiz not taken'
                  : 'quiz ${hist.last.score}/${quiz.questions.length}',
          ].join(' · ');
          return Card(
            elevation: 0,
            margin: const EdgeInsets.symmetric(vertical: 6),
            color: scheme.surfaceContainerLow,
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () => openModule(context, m, onDone: () => setState(() {})),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    SizedBox(
                      width: 44,
                      height: 44,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          CircularProgressIndicator(
                            value: idx.isEmpty ? 0 : d / idx.length,
                            strokeWidth: 4,
                            backgroundColor: scheme.surfaceContainerHighest,
                          ),
                          Center(
                            child: d == idx.length && idx.isNotEmpty
                                ? Icon(Icons.check, color: scheme.primary)
                                : Text('${mi + 1}',
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w700)),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(m.title,
                              style: const TextStyle(
                                  fontSize: 17, fontWeight: FontWeight.w700)),
                          const SizedBox(height: 2),
                          Text(m.blurb, style: const TextStyle(fontSize: 14)),
                          const SizedBox(height: 4),
                          Text(status,
                              style: TextStyle(
                                  fontSize: 13, color: scheme.onSurfaceVariant)),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right),
                  ],
                ),
              ),
            ),
          );
        }),
    ];
  }


  Widget _track() => _page([
        _heading('12-week roadmap'),
        ..._roadmap(),
        const SizedBox(height: 12),
        _heading('Weekly scorecard'),
        ..._scorecard(),
      ]);

  Widget _learn() => _page([
        _heading('Rank it'),
        ...peopleToolCards(context, _p!, () => setState(() {})),
        const SizedBox(height: 12),
        ..._course(),
        const SizedBox(height: 12),
        _heading('Videos'),
        ..._videos(),
      ]);

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: _tabs.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('People'),
          actions: [progressAction(context, onReturn: () => setState(() {}))],
          bottom: const FolderTabBar(tabs: _tabs),
        ),
        body: _p == null
            ? const Center(child: CircularProgressIndicator())
            : Builder(
                builder: (tabCtx) => TabBarView(
                  children: [
                    _start(tabCtx),
                    _foundations(),
                    _social(),
                    _visibility(),
                    _invitations(),
                    _track(),
                    _learn(),
                    _quizzes(),
                  ],
                ),
              ),
      ),
    );
  }
}
