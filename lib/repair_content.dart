// Content for the Repair tab. Every line is original.
import 'reset_content.dart' show ResetPlan, PlanSection;

class Script {
  final String group;
  final String title;
  final String when;
  final List<String> lines; // say these, in order
  final String tip;
  const Script(this.group, this.title, this.when, this.lines, this.tip);
}

const repairIntro =
    'For couples, and for any relationship worth repairing: a partner, a friend, '
    'family. Use what fits. Repair works when both people are safe and both are '
    'willing to try.';

const safetyNote =
    'If you feel afraid, controlled or unsafe with someone, that is not a '
    'communication problem. Put your safety first: talk to someone you trust, '
    'contact a domestic violence hotline, and make a safety plan.';

// ---------- Scripts ----------

const scriptGroups = ['Starting', 'During', 'After', 'Trust', 'Distance'];

const scripts = [
  // Starting a hard conversation
  Script('Starting', 'Bringing up something hard',
      'You have been holding something in and want to raise it without a fight.', [
    'Can I bring up something that has been on my mind? Is now a good time?',
    'I want us to feel good about this, so I’m saying it now rather than letting it build up.',
    'When [what happened], I felt [feeling].',
    'What I need is [need]. Would you be willing to [small, specific request]?',
  ], 'Pick a calm moment, keep it to one topic, and leave out "always" and "never".'),
  Script('Starting', 'Saying what you need',
      'Something would help you feel closer or safer, and you have not asked for it clearly.', [
    'I’ve noticed I feel more [connected / relaxed / secure] when [example].',
    'It would mean a lot to me if we could [specific request].',
    'Is that something you’d be up for? What would make it easy for you?',
  ], 'Make the request small and specific, and ask what they need too.'),
  Script('Starting', 'Asking to talk later',
      'Something needs a real talk, but now is the wrong time.', [
    'There’s something I’d like to talk about, and it deserves our full attention.',
    'Now isn’t a great time for me. Could we sit down [tonight after dinner / Saturday morning]?',
    'It’s nothing to panic about. I just want us to have time for it.',
  ], 'Naming a time keeps it from being dodged, and "nothing to panic about" (when true) lowers worry.'),
  Script('Starting', 'Setting a boundary kindly',
      'Something keeps happening that does not work for you.', [
    'I care about us, so I want to be clear about something.',
    'When [behavior], it doesn’t work for me.',
    'Going forward, I’m going to [what you will do], so I don’t end up resentful.',
    'I’m not trying to control you. I’m telling you what I need to stay close.',
  ], 'A boundary is about what you will do, not an order about what they must do.'),

  // During an argument
  Script('During', 'Taking a break',
      'You are flooded: heart racing, can’t think straight, about to say something you’ll regret.', [
    'I’m getting too worked up to listen well right now.',
    'I need about [20 minutes / an hour] to calm down.',
    'I’m not walking away from this. I’ll come back at [time] and we can finish it.',
  ], 'Always name a return time, then actually come back.'),
  Script('During', 'Coming back after a break',
      'You took a break and are ready to try again.', [
    'Thanks for giving me that time. I’m calmer now.',
    'I want to understand your side first. Can you tell me again what upset you most?',
    'Let me make sure I get it: you felt [feeling] when [event]. Is that right?',
  ], 'Start with listening, not your rehearsed argument.'),
  Script('During', 'When they are upset with you',
      'Your partner is upset about something you did, and you feel defensive.', [
    'Okay. I want to hear this, even though part of me wants to defend myself.',
    'What I’m hearing is [reflect back]. Did I get that right?',
    'That makes sense. I can see why that hurt.',
    'The part I’m responsible for is [your part].',
  ], 'Validating is not agreeing. Owning even a small part lowers the temperature fast.'),
  Script('During', 'Repair phrases',
      'The argument is spiraling and you want to steer it back.', [
    'That came out wrong. Can I try again?',
    'You’re right about that part.',
    'I’m getting defensive. Give me a second.',
    'Can we start over? I want to understand you.',
    'We’re on the same team here.',
    'I love you. I just want us to sort this out.',
    'That came out harsher than I meant. Can I start over?',
  ], 'When your partner offers one of these, accept it, even if it’s clumsy.'),

  // After
  Script('After', 'Apologizing for real',
      'You hurt someone and want to make it right.', [
    'I want to apologize for [specific thing I did].',
    'I can see it made you feel [their feeling], and that makes sense.',
    'That was my choice, and there’s no excuse for it.',
    'From now on, I’m going to [specific change].',
    'Is there anything else you need from me right now?',
  ], 'No "but", no "if you felt…". Then let them respond in their own time.'),
  Script('After', 'Ending a fight for the night',
      'You haven’t solved it, but you need to sleep.', [
    'We haven’t finished this, and that’s okay.',
    'I still love you, and I’m not going anywhere.',
    'Can we pick it up [tomorrow at a time]? For now I’d like us to rest.',
  ], 'Not every argument needs to end tonight. It does need a plan to come back.'),
  Script('After', 'Opening a weekly check-in',
      'Starting your weekly 20-minute check-in.', [
    'One thing I appreciated about you this week was [specific thing].',
    'Something that went well for us was [moment].',
    'Something that was hard for me was [moment], and what I need is [need].',
    'This week, I’d love for us to [something to look forward to].',
  ], 'Start and end with appreciation. Save big topics for their own time if needed.'),

  // Trust
  Script('Trust', 'After you broke trust',
      'You lied, hid something or broke a promise, and want to start repairing.', [
    'I broke your trust when I [what you did], and I’m not going to minimize it.',
    'You can ask me anything about it, and I’ll answer honestly.',
    'I know words won’t fix this. I’m going to show you through what I do, for as long as it takes.',
    'What would help you feel safer right now?',
  ], 'Expect questions to come back many times. Answer patiently every time.'),
  Script('Trust', 'When you were the one hurt',
      'Someone broke your trust and you want to say what you need.', [
    'What happened hurt me deeply, and I’m not ready to act like it didn’t.',
    'To feel safe again, I need [openness / honesty / check-ins / time].',
    'I’m not promising how long this will take. I’m going to watch what you do, not just what you say.',
  ], 'You are allowed to take time, ask questions and decide what you need.'),
  Script('Trust', 'Asking a hard question',
      'You need an honest answer about something that worries you.', [
    'I need to ask you something, and I’d rather hear a hard truth than a kind lie.',
    '[Your question.]',
    'Whatever the answer is, I’d like us to talk about it calmly.',
  ], 'Ask when you both have time, and be ready to listen to the whole answer.'),

  // Distance
  Script('Distance', 'When a call goes badly',
      'A long-distance call turned tense or ended badly.', [
    'That call didn’t go how I wanted, and I hate leaving it like that.',
    'I think I was [tired / stressed / missing you], and it came out wrong.',
    'Can we talk again [time] when we both have more energy?',
  ], 'Do not leave it in silence. Distance makes silence feel much bigger.'),
  Script('Distance', 'Talking about loneliness or jealousy',
      'Being apart is bringing up feelings you have not shared.', [
    'I want to tell you something I’ve been feeling, and it’s not an accusation.',
    'Sometimes when we’re apart, I feel [lonely / insecure / jealous], especially when [situation].',
    'What would help me is [specific idea, like a goodnight call].',
    'Do you ever feel that way too?',
  ], 'Share it early, on a call, before it turns into a fight over text.'),
];

// ---------- Steps (conflict process) ----------

const conflictPlan = ResetPlan('rp_conflict', 'Resolve a disagreement in 8 steps',
    'Work through these together, in order. Tick each step as you go, then reset for next time.', [
  PlanSection('Get ready', [
    'Check yourself: if you are flooded, take a 20+ minute break first',
    'Agree on a time when you both have energy and privacy',
    'Each write down the one topic and what you need, in one sentence',
  ]),
  PlanSection('Talk and listen', [
    'One person speaks for a few minutes without interruption, using feeling, need, request',
    'The listener reflects back until the speaker says "yes, that’s it"',
    'Swap roles and repeat',
  ]),
  PlanSection('Solve it', [
    'Name the need under the issue for each of you',
    'Brainstorm options together, then agree on one small step and a date to check how it is going',
  ]),
]);

// ---------- Reconnect ----------

const reconnectPlans = [
  ResetPlan('rp_7day', '7-day reconnection',
      'One small thing each day for a week. Tick each day when you have done it.', [
    PlanSection('Day by day', [
      'Day 1: A real hello and goodbye, phones down, with a hug',
      'Day 2: Tell them three specific things you appreciate',
      'Day 3: Ten minutes of "best and hardest part of your day"',
      'Day 4: Do one of their chores without being asked',
      'Day 5: Ask them a question you have never asked before',
      'Day 6: Do something new together, however small',
      'Day 7: Share a favorite memory of the two of you',
    ]),
  ]),
  ResetPlan('rp_weekly', 'Weekly check-in (20 minutes)',
      'Run this once a week. Reset it each time.', [
    PlanSection('The check-in', [
      'Each share one thing you appreciated this week',
      'Each share something that went well',
      'Each share anything that hurt or felt hard, using feeling, need, request',
      'Each say what you need this week',
      'Plan something to look forward to',
      'End with one more appreciation',
      'Rate the week with the relationship check on the Test tab',
    ]),
  ]),
  ResetPlan('rp_distance', 'Long-distance connection week',
      'A week of structure for couples who are apart.', [
    PlanSection('This week', [
      'Schedule three calls you both protect, at times that suit you both',
      'Watch something or play a game together online',
      'Send something physical in the mail',
      'Share one photo a day of something ordinary in your life',
      'Have one honest talk about what is hard about being apart',
      'Set or confirm the date of your next visit',
    ]),
  ]),
  ResetPlan('rp_c2c', 'Conflict to connection: 7 days',
      'A week of small steps that turn fighting into teamwork. Tick each day once you have done it.', [
    PlanSection('Day by day', [
      'Day 1: Each take the Conflict style check and share your results',
      'Day 2: Fill in the cycle map together and give your loop a name',
      'Day 3: Agree on a break signal and a "restart" phrase',
      'Day 4: Use the matter meter on one small disagreement',
      'Day 5: Before one real talk, do the Connect first steps',
      'Day 6: Tell each other one thing you appreciated about how the other handled a disagreement',
      'Day 7: Run a weekly check-in and talk about what changed this week',
    ]),
  ]),
  ResetPlan('rp_24days', '24 days of us',
      'A small shared moment every day for 24 days, like an advent calendar for your relationship. Works any month.', [
    PlanSection('Week 1', [
      'Day 1: Write each other a short note and swap',
      'Day 2: Cook a meal together from scratch',
      'Day 3: Go for a walk with phones left at home',
      'Day 4: Each share your favorite memory of the two of you',
      'Day 5: Watch a movie one of you loved as a kid',
      'Day 6: Plan a small trip or day out, even if it is months away',
    ]),
    PlanSection('Week 2', [
      'Day 7: Breakfast in bed for one of you',
      'Day 8: Ask "What made you feel close to me lately?"',
      'Day 9: Try something neither of you has done before',
      'Day 10: Make a playlist of songs that remind you of each other',
      'Day 11: A no-screens evening with a game or cards',
      'Day 12: Tell them three specific things you appreciate',
    ]),
    PlanSection('Week 3', [
      'Day 13: Recreate your first date, or your best one',
      'Day 14: Ask "What can I take off your plate this week?" and do it',
      'Day 15: Look through old photos together',
      'Day 16: Each pick a small surprise under a set budget',
      'Day 17: Go somewhere with a view',
      'Day 18: Share one dream you have not said out loud',
    ]),
    PlanSection('Week 4', [
      'Day 19: Do a chore they usually do, without being asked',
      'Day 20: Dance in the kitchen to one song',
      'Day 21: Ask "Do you still feel loved by me?" and just listen',
      'Day 22: Plan next month\'s date nights together',
      'Day 23: Write a letter about what you love about them right now',
      'Day 24: Celebrate finishing: pick your favorite day and do it again',
    ]),
  ]),
];

const reconnectIdeas = [
  'Cook a dish neither of you has made before.',
  'Take a walk somewhere new and leave your phones in your pockets.',
  'Ask: what is something you have always wanted to try but never said?',
  'Make a playlist of songs that remind you of each other.',
  'Recreate your first date, or the best one you have had.',
  'Write each other a short letter about what you love right now.',
  'Have a no-screens evening with a board game or cards.',
  'Plan a trip together, even if it is a year away.',
  'Ask: what is a small thing I do that makes you feel loved?',
  'Take a class together: dancing, cooking, climbing, pottery.',
  'Watch the sunrise or sunset together.',
  'Each pick a childhood favorite food and make both.',
  'Share three things you are proud of each other for this year.',
  'Go somewhere within an hour you have never been.',
  'Swap phones for an evening and only talk.',
  'Ask: what has been on your mind lately that you have not said?',
  'Long distance: start the same book and talk about a chapter each week.',
  'Long distance: cook the same recipe on a video call.',
  'Long distance: send a voice note instead of a text today.',
  'Long distance: plan your next visit hour by hour together.',
  'Make a list of ten things you want to do together this year.',
  'Give a specific compliment about something they did, not how they look.',
  'Spend 20 minutes doing their favorite activity with real interest.',
  'Ask: what would make this week easier for you?',
];

// ---------- Trust ----------

const trustPlans = [
  ResetPlan('rp_trust_broke', 'If you broke trust',
      'Steps for the person who caused the hurt. Go slowly and keep going.', [
    PlanSection('Right away', [
      'Tell the full truth, without making them dig for it',
      'Give a real apology: name it, see the hurt, own it, say what changes',
      'Do not ask for forgiveness or set a timeline',
    ]),
    PlanSection('The weeks after', [
      'Answer questions patiently, even repeated ones',
      'Be open without being asked: plans, changes, who you are with',
      'Keep small promises exactly, every time',
      'Notice and stop anything that would worry them, before they ask',
    ]),
    PlanSection('Longer term', [
      'Look at what led you to break trust, and change it',
      'Consider counseling, alone or together',
      'Accept that setbacks and hard days are part of healing',
    ]),
  ]),
  ResetPlan('rp_trust_hurt', 'If you were hurt',
      'Steps for the person rebuilding their trust. Your pace is the right pace.', [
    PlanSection('First', [
      'Give yourself time; you do not have to decide anything yet',
      'Talk to someone you trust outside the relationship',
      'Write down what you need to feel safe again',
    ]),
    PlanSection('Rebuilding', [
      'Share your needs clearly, using feeling, need, request',
      'Ask the questions you need answered',
      'Watch whether actions match words over weeks, not days',
      'Notice small signs of real change, as well as setbacks',
    ]),
    PlanSection('Deciding', [
      'Check in with yourself: am I healing, or just waiting?',
      'Consider counseling to help you decide or rebuild',
      'Remember that forgiveness is your choice, and so is leaving',
    ]),
  ]),
];

const trustNotes = [
  'Trust is rebuilt in small, kept promises, not in one big gesture.',
  'Repeated questions are part of healing. Answer them every time.',
  'Words start repair. Consistent behavior over time finishes it.',
  'Forgiveness cannot be rushed or demanded.',
];

// ---------- Check-in (progress tracking) ----------

const relationshipCheck = [
  ['Feeling heard', 'When I share something, I feel listened to.'],
  ['Trust', 'I trust what they say and that they have my back.'],
  ['Fair fights', 'We disagree without insults, contempt or shutting down.'],
  ['Repair', 'After a conflict, we make up and actually move on.'],
  ['Appreciation', 'We say thank you and notice the good in each other.'],
  ['Closeness', 'I feel emotionally and physically close to them.'],
  ['Time together', 'We spend real, phone-free time together.'],
  ['Fun', 'We laugh and enjoy each other.'],
  ['Support', 'I can count on them when life gets hard.'],
  ['Shared future', 'We are working toward things we both want.'],
];

const relationshipTips = {
  'Feeling heard': 'Practice reflecting back and validating (Listening module).',
  'Trust': 'Look at the Trust tab, and keep small promises exactly.',
  'Fair fights': 'Use the 8 steps and agree on a break signal.',
  'Repair': 'Pick two repair phrases you can both use mid-argument.',
  'Appreciation': 'Tell them one specific thing you appreciate every day this week.',
  'Closeness': 'Try the 7-day reconnection plan.',
  'Time together': 'Protect one phone-free evening this week.',
  'Fun': 'Pick a new thing to do together from Reconnect ideas.',
  'Support': 'Ask: what would make this week easier for you?',
  'Shared future': 'Make a list of ten things you want to do together this year.',
};

/// Week-by-week milestones.
const milestones = [
  ['Week 1', 'We each took the relationship check and read "Your side of it".'],
  ['Week 2', 'We had one hard conversation using a soft start and feeling, need, request.'],
  ['Week 3', 'We agreed on a break signal and used it at least once.'],
  ['Week 4', 'We ran our first weekly check-in.'],
  ['Week 5', 'We completed the 7-day reconnection plan.'],
  ['Week 6', 'We resolved one recurring issue using the 8 steps.'],
  ['Week 7', 'We did something new together.'],
  ['Week 8', 'We retook the relationship check and compared it with week 1.'],
];

/// Trigger map prompts (self-reflection).
const triggerPrompts = [
  'What happened? (Just the facts.)',
  'What did I feel, in my body and emotions?',
  'What did I tell myself it meant?',
  'Does this remind me of anything from my past?',
  'What did I do next?',
  'What do I need, and what would I like to do next time?',
];

// ---------- Conflict to connection tools ----------

const connectFirstPlan = ResetPlan('rp_connect_first', 'Connect first',
    'Three minutes before any hard talk. Reach for each other before reaching for a solution.', [
  PlanSection('Before you talk', [
    'Sit side by side or face each other, phones away',
    'A hug or a hand on the shoulder, if it is welcome',
    'Say: "I’m on your side, and I want us to sort this out together"',
    'Each say one thing you appreciate about the other',
    'Agree on the one topic, then start soft',
  ]),
]);

/// Cycle map: [label, hint]
const cycleMapPrompts = [
  ['When things get tense, I tend to…', 'Push for an answer, raise my voice, go quiet, leave, joke it away…'],
  ['When I do that, they tend to…', 'Shut down, push back harder, get defensive, cry…'],
  ['Underneath, I’m afraid that…', 'I don’t matter, I’ll be blamed, I’m failing, they’ll leave…'],
  ['Underneath, they might be afraid that…', 'Your best guess, or ask them'],
  ['Our loop’s name (so we can call it out):', 'For example "the chase", "the storm and the shell"'],
  ['To break it, I will…', 'Slow down and soften, or stay and say when I’ll come back'],
  ['To break it, I’ll ask them to…', 'One small, specific request'],
];

/// Conflict style check: statement, style key. Agree 1–5.
/// a = avoid, v = talk it out, h = heated, p = pursue, w = withdraw
const conflictStyleItems = [
  ['I would rather let small things go than bring them up.', 'a'],
  ['I often agree just to end a disagreement.', 'a'],
  ['I like to talk a problem through calmly until we both understand.', 'v'],
  ['I try to see the other side before giving mine.', 'v'],
  ['I get passionate and loud when I disagree, then get over it fast.', 'h'],
  ['A good argument can clear the air for me.', 'h'],
  ['When they go quiet, I push harder for a response.', 'p'],
  ['I need to resolve things right away, or I can’t relax.', 'p'],
  ['When things get heated, I shut down or leave the room.', 'w'],
  ['I need time alone before I can talk about a conflict.', 'w'],
];

const conflictStyleNames = {
  'a': 'Let-it-go',
  'v': 'Talk-it-out',
  'h': 'Heated',
  'p': 'Pursuer',
  'w': 'Withdrawer',
};

const conflictStyleNotes = {
  'a': 'You keep the peace, which helps, but unspoken issues can build into resentment. Practice raising one small thing early, kindly.',
  'v': 'You aim for understanding, which is a strength. Watch that talking it through does not turn into talking it to death; some things just need a decision.',
  'h': 'You bring energy and honesty and recover fast. Make sure heat never turns into insults or contempt, and repair quickly afterwards.',
  'p': 'You move toward problems, which shows you care. When you push, the other person may retreat further. Slow down, soften, and give them time to come back.',
  'w': 'You protect the peace by stepping back, which is fine for calming down. Always say when you will come back, then do, so it does not feel like abandonment.',
};

// ---------- Steady: being safe to be around ----------

const steadyIntro =
    'When someone pulls back, the urge is to explain, chase and fix. That usually '
    'reads as pressure. These tools help you get steadier: calm in your body, '
    'reliable in what you do, and easy to be around.';

const steadyHonestNote =
    'Do this to become steadier for its own sake, not as a technique to get a '
    'result. People can feel the difference. No method can control how someone '
    'else feels or promise they will come back.';

/// Daily practice, about 10 minutes. [title, detail]
const steadyPractice = [
  ['Settle first (2 min)', 'Slow breathing until your body calms: in for 4, out for 6.'],
  ['One reliable action', 'Do one thing you said you would, on time, without being reminded.'],
  ['One sincere appreciation', 'Notice one specific good thing. Say it only if it’s welcome; otherwise write it down.'],
  ['Skip one fix-it urge', 'Don’t send the extra text, re-explain, or push for a talk. Let one urge pass.'],
  ['One line of reflection', 'Write down how you reacted today and what you would keep or change.'],
];

/// Three fix-it mistakes: [mistake, why it backfires, instead]
const fixItMistakes = [
  ['Pushing for a talk on your timeline',
      'Insisting on resolving it now tells them their pace does not matter.',
      'Say once that you are ready when they are, then let them choose when.'],
  ['Over-explaining and over-apologizing',
      'Long explanations sound like defending yourself, and repeated apologies ask them to comfort you.',
      'Own it in a sentence or two, then let your actions carry the rest.'],
  ['Keeping score of your effort',
      '"I’ve been trying so hard" turns your changes into a bill they owe.',
      'Keep changing because it is who you want to be, whether or not they notice.'],
];

/// Before-you-send flags: [regex, label, fix]
const sendFlags = [
  [r'\b(always|never)\b', 'Always / never', 'Absolutes start arguments. Describe one moment instead.'],
  [r'\bwhy (won.?t|don.?t|didn.?t|aren.?t|can.?t|do|did) you\b', 'Accusing question', '"Why won’t you…" sounds like blame. Say what you feel and need.'],
  [r'\byou (made|make) me\b', 'Blame', 'Own your feeling: "I felt…" instead of "you made me…".'],
  [r'\bwe need to talk\b', 'Alarm opener', 'This raises worry. Name the topic and ask when suits them.'],
  [r'\b(please|begging|one more chance|just give me)\b', 'Pleading', 'Pleading adds pressure. State what you’d like once, calmly.'],
  [r'\b(i.?ve been (trying|so good|doing everything)|after everything)\b', 'Score-keeping', 'Pointing to your effort asks them to pay you back. Leave it out.'],
  [r'\b(if you don.?t|or else|last chance|i.?ll be done|i.?m done)\b', 'Ultimatum', 'Threats push people away. If it’s a real boundary, say it calmly in person.'],
  [r'\bsorry\b[^.!?]*\bbut\b', 'Sorry, but', 'A "but" cancels the apology. End the apology at the full stop.'],
  [r'\b(whatever|fine then|forget it)\b', 'Passive-aggressive', 'Say the real feeling instead.'],
  [r'([!?]){2,}', 'Heated punctuation', 'Multiple ! or ? read as shouting. One is plenty.'],
];

/// Context checks: tick if true. Each one adds pressure.
const sendContext = [
  'They haven’t replied to my last message yet',
  'I’m upset, anxious or worked up right now',
  'I’m mainly hoping this makes them respond',
  'I’d feel hurt or angry if they don’t answer',
];

const letGoPlan = ResetPlan('rp_letgo_plan', 'If they need space or said it’s over',
    'Respecting a no, and taking care of yourself. Go at your own pace.', [
  PlanSection('Respect it', [
    'If they asked for space, send one calm message that you will respect it, then stop',
    'If they said it is over, accept it out loud, even if you disagree',
    'If they are seeing someone new, step back fully: no competing, checking or interfering',
  ]),
  PlanSection('Take care of you', [
    'Mute or unfollow their accounts so you are not checking',
    'Tell one or two friends what happened and see them this week',
    'Keep your daily basics: sleep, food, movement',
    'Let yourself be sad without needing to fix it',
  ]),
  PlanSection('Grow from it', [
    'Write down what you would do differently next time',
    'Keep the steady practice going, for yourself',
    'Retake the Steadiness check in four weeks and compare',
  ]),
]);

const steadinessItems = [
  ['Calm', 'I stay calm when they are cold or distant.'],
  ['No chasing', 'I don’t send extra messages when they don’t reply.'],
  ['Short ownership', 'I own my part in a sentence or two, without long explanations.'],
  ['Reliability', 'I do what I say I will, on time.'],
  ['Their pace', 'I let them set the pace for hard conversations.'],
  ['Own life', 'My mood does not depend on how they respond to me.'],
  ['No score-keeping', 'I don’t point out how hard I have been trying.'],
  ['Settling', 'I can calm my body down when I feel anxious.'],
];

const steadinessTips = {
  'Calm': 'Do the 2-minute settle on the Steady tab before reacting.',
  'No chasing': 'Run every message through "Before you send" this week.',
  'Short ownership': 'Write your apology, then cut it in half.',
  'Reliability': 'Add three small promises to the say/do tracker and keep them.',
  'Their pace': 'Say once "I’m ready when you are", then wait.',
  'Own life': 'Plan one thing this week you would enjoy on your own.',
  'No score-keeping': 'Read "Three fix-it mistakes" on the Steady tab.',
  'Settling': 'Practice the breathing settle daily, even when calm.',
};
