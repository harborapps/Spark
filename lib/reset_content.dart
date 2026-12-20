// Content for the Reset tab. Every line is original.

class RoutineItem {
  final String id;
  final String title;
  final String sub;
  const RoutineItem(this.id, this.title, this.sub);
}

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

const resetIntro =
    'Discipline is not a personality trait. It is a loop you can build: small '
    'wins, earned rewards, and proof that you keep your word to yourself.';

// ---------- Today ----------

const dailyRoutine = [
  RoutineItem('morning', 'Phone-free first 30–60 minutes',
      'Water, daylight, a little movement. Your first win comes from you.'),
  RoutineItem('task', 'One task done before breakfast',
      'Chosen last night, under 20 minutes. A small win your brain counts.'),
  RoutineItem('move', 'Moved my body',
      'A walk, a workout or a stretch. 10 minutes counts.'),
  RoutineItem('deep', 'Deep work block finished',
      'Phone out of reach, one task, a timer on.'),
  RoutineItem('reward', 'Rewards earned, not taken early',
      'The good stuff came after the work.'),
  RoutineItem('audit', 'Night audit done',
      'Answer the three questions below before bed.'),
];

const auditPrompts = [
  'Today I finished…',
  'My hardest moment was…',
  'Tomorrow I will…',
];

const neverMissTwice =
    'Missed yesterday? That is fine. The rule is never miss two days in a row. '
    'On a bad day, do a smaller version so you never have a zero day.';

// ---------- Plans ----------

const resetPlans = [
  ResetPlan('weekend', 'One-weekend reset',
      'No January, no 90-day challenge. One focused weekend to clear your head and set up the week.', [
    PlanSection('Friday night', [
      'Clear and clean the room you wake up in',
      'Brain dump: write down everything on your mind',
    ]),
    PlanSection('Saturday', [
      'Walk 60–90 minutes somewhere green, no phone',
      'Clean up your feed: unfollow or mute what drains you',
      'Plan next week: one priority, three key tasks, time blocks',
    ]),
    PlanSection('Sunday', [
      'Write a few lines about who you are becoming',
      'Pick one habit and tie it to a cue ("after coffee, I read 10 pages")',
      'Set a 15-minute weekly check-in so the reset keeps going',
    ]),
  ]),
  ResetPlan('14day', '14-day reset',
      'Two weeks of simple rules for your mind, discipline and energy. Tick each once you are doing it daily.', [
    PlanSection('Reset your mind', [
      'Cut added sugar, fizzy drinks and sweet coffees',
      'Write what excites you, what you would fight for, and how you could help others',
      'No mindless scrolling or background noise',
    ]),
    PlanSection('Build discipline', [
      'Give one skill or project 1–3 focused hours a day',
      'Train daily (new to it? push-ups, squats and planks)',
      'Build meals around protein, whole foods and plenty of plants',
    ]),
    PlanSection('Recharge', [
      '7–9 hours of sleep: dark room, screens off an hour before bed, same wake time',
      'Finish one book in the 14 days',
      '20–30 minutes a day with no music or podcasts',
    ]),
    PlanSection('Lock it in', [
      'On day 14, write down what improved',
      'Decide which rules you keep from now on',
    ]),
  ]),
  ResetPlan('30day', '30-day reset',
      'Four weeks, one layer at a time. Do not start the next week until the last one feels normal.', [
    PlanSection('Week 1 · Foundation', [
      'Same wake time every day',
      'A 10-minute walk outside every morning',
      'Last hour before bed phone-free',
    ]),
    PlanSection('Week 2 · Upgrade', [
      'Journal for 10 minutes a day, even if it is messy',
      'Read 5 pages daily, any book',
      'Reset your room every Sunday',
    ]),
    PlanSection('Week 3 · Push through', [
      'Choose one skill and practice it daily',
      'Do one hard thing each day',
      'Spend less time with what drains you, more with what grows you',
    ]),
    PlanSection('Week 4 · Lock in', [
      'Write your goals down and keep them where you see them',
      'Review the month honestly',
      'Choose what continues next month',
    ]),
  ]),
  ResetPlan('sunday', 'Sunday 10-minute plan',
      'Run this every week so the week does not run you. Untick everything with Reset when you start fresh.', [
    PlanSection('Plan the week', [
      'Brain dump everything onto the page first',
      'Rate last week 1–10: energy, work, people, home, mind',
      'Pick your one priority for the week',
      'Choose the big three tasks that move it forward',
      'Give each of the three a time slot',
      'Decide what you will protect and what you will say no to',
    ]),
  ]),
  ResetPlan('evening', 'Home tired at 7 pm',
      'An evening routine for long workdays, so the night does not disappear into the couch.', [
    PlanSection('7:00 – 9:00 pm', [
      'Change clothes the moment you walk in',
      'Eat a real meal before you sit on the couch',
      'Take a 20-minute walk or stretch',
      'Do one small thing for your home',
    ]),
    PlanSection('9:00 – 10:30 pm', [
      'Prepare tomorrow in 10 minutes: clothes, bag, food, list',
      'Screens off 30–60 minutes before bed',
      'Read or do the night audit, then sleep',
    ]),
  ]),
  ResetPlan('shutdown', '5-minute night shutdown',
      'Three steps that help your mind switch off.', [
    PlanSection('Every night', [
      'Write tomorrow’s to-do list',
      'Make each item specific ("send the draft to Mike", not "work on project")',
      'Circle the one task that matters most',
    ]),
  ]),
  ResetPlan('mind7', '7-day mind reset',
      'A calm week to clear the noise. Tick each rule once you have kept it for all seven days.', [
    PlanSection('Rules for all 7 days', [
      'Wake at the same time, drink water, get daylight',
      'Eat lunch offline',
      'One walk outside every day',
      'Real meals, no grazing in front of a screen',
      'One in-person conversation a day',
      'No screens after 9 pm',
      'Five minutes of writing before bed',
    ]),
  ]),
  ResetPlan('identity', 'One-day identity reset',
      'A single day to see clearly why you are stuck and decide who you are becoming. Morning digs, daytime check-ins, evening plan.', [
    PlanSection('Morning: dig deep', [
      'Write what you have learned to put up with: the dull, constant frustrations',
      'Write what you complain about but never fix',
      'Anti-vision: describe an average day five years from now if nothing changes',
      'Vision: describe an ordinary day three years from now in the life you want',
      'Write one thing the future you does every week, and do it this week',
    ]),
    PlanSection('During the day', [
      'Set three reminders to ask: what am I avoiding right now?',
      'Ask: if someone watched my day on camera, what would they say I want?',
      'Ask: when did I last feel really alive, and what was I doing?',
    ]),
    PlanSection('Evening: put it together', [
      'Write in one sentence why you have really been stuck',
      'Name the pattern you are up against, like a villain in a story',
      'Set a 1-year goal (the main mission) and a 1-month project (the next boss fight)',
      'Write two or three rules you will live by while you work on it',
      'Block time tomorrow for three things the new you would do without debate',
    ]),
  ]),
  ResetPlan('last31', 'The last 31 days of the year',
      'One afternoon to plan a strong finish to the year, so January starts with momentum instead of a promise.', [
    PlanSection('Set the targets', [
      'Write three things you want done by December 31',
      'Pick two or three small, realistic body goals (bed by 11:30, walk daily, more water)',
      'Decide how you will protect your mind: less drama, better feeds, daily reading',
      'Write one thing that would make you proud of your work by year end',
    ]),
    PlanSection('Live a little', [
      'Plan a few things you will actually enjoy: dinners, friends, a day outside',
      'Book one of them on the calendar now',
    ]),
    PlanSection('Leave things behind', [
      'Write the habits and inputs you are leaving in this year',
      'Take a photo and write a note today; compare on December 31',
      'Write a letter to yourself for next December',
    ]),
  ]),
];

// ---------- Check-ups ----------

/// Life check: rate each 1–5.
const lifeCheck = [
  ['Sleep', 'I sleep enough and wake at a steady time.'],
  ['Body & energy', 'I move most days and have energy for my life.'],
  ['Food', 'I mostly eat real meals, not whatever is fastest.'],
  ['Money', 'I know where my money goes and have some cushion.'],
  ['Work or study', 'My days move something forward that matters to me.'],
  ['Home & space', 'My space is clean enough to feel calm in.'],
  ['Close friendships', 'I have people I enjoy who make an effort back.'],
  ['Support circle', 'I know who I would call for a ride or a rough week.'],
  ['Mind & mood', 'I feel mostly steady, not stuck or overwhelmed.'],
  ['Direction', 'I know what I am working toward this season.'],
  ['Life admin', 'I can find my accounts, insurance and bill dates fast.'],
];

const lifeCheckTips = {
  'Sleep': 'Start with the Recharge part of the 14-day reset.',
  'Body & energy': 'Add a 10-minute walk to your daily routine.',
  'Food': 'Build meals around protein, whole foods and plants this week.',
  'Money': 'Write down every purchase for a week, then cut one thing.',
  'Work or study': 'Protect one deep work block a day.',
  'Home & space': 'Clear one zone completely in the next 24 hours.',
  'Close friendships': 'Text a friend you miss with a specific plan.',
  'Support circle': 'Name two people you could call, and check in with one.',
  'Mind & mood': 'Try the 7-day mind reset, and talk to someone if it lasts.',
  'Direction': 'Take the Finding direction module and pick one 90-day goal.',
  'Life admin': 'Set up account recovery and put key details in one place.',
};

/// Energy check: yes/no signs of running on empty.
const energyCheck = [
  'I put off tasks that feel heavy, even simple ones.',
  'I am busy all day but cannot say what I got done.',
  'Small decisions, like what to eat, feel exhausting.',
  'I am harder on myself than anyone else is.',
  'I wake up tired even after enough sleep.',
  'Things I used to enjoy feel flat.',
  'I rely on scrolling to switch off.',
];

String energyResult(int yes) {
  if (yes <= 2) {
    return 'Doing okay. Keep your routine steady and protect your sleep.';
  }
  if (yes <= 4) {
    return 'Running low. Slow down a little: fewer commitments, earlier nights, more time outside. The Hard resets module can help.';
  }
  return 'Running on empty. Lower the bar for a while, drop what you can, and rebuild in small steps. If this has lasted for weeks, talk to a doctor or counselor.';
}

/// Honest questions: reflection prompts, one at a time.
const reflectionPrompts = [
  'What did I keep saying yes to this year that I wish I had refused?',
  'What am I pretending not to know?',
  'What does one ordinary good day look like a year from now?',
  'If someone saw my screen time, what would they think I value?',
  'When did I last do something that scared me?',
  'Am I protecting my peace, or hiding from my potential?',
  'What would I try tomorrow if nobody was watching?',
  'What have I learned to put up with?',
  'If a smart friend ran my life for a year, what would they cut first?',
  'What would I do this week if I trusted myself?',
  'Which habit would my future self thank me for?',
  'Who leaves me feeling better after we talk?',
  'What am I waiting to feel ready for?',
  'What story about myself am I ready to stop telling?',
  'What does my life look like in five years if nothing changes?',
  'What would make me proud of this month?',
  'What is one thing I keep starting over? What would make it stick?',
  'Where did I feel most like myself this week?',
  'What do I want more of before the year ends?',
  'What am I done with?',
];

// ---------- Instead of scrolling ----------

/// Mood -> things to do instead of picking up your phone.
const scrollSwaps = {
  'Anxious': [
    'Write down what is actually bothering you, in one sentence',
    'Walk around the block without your phone',
    'Take a hot shower and reset',
    'Breathe out longer than you breathe in for two minutes',
    'Tidy one small surface',
    'Text a friend instead of scrolling',
    'Brain-dump tomorrow\'s to-do list',
    'Step outside and look at the sky for five minutes',
  ],
  'Bored': [
    'Learn one new recipe',
    'Read 10 pages of any book',
    'Clear out 50 old photos',
    'Rearrange one corner of your room',
    'Write a letter you will never send',
    'Learn 10 words of a new language',
    'Sketch whatever is in front of you',
    'Fix something you have been ignoring',
    'Plan a solo outing for this weekend',
  ],
  'Tired': [
    'Go to bed 30 minutes earlier',
    'Lie down with music and your eyes closed',
    'Put your phone in another room',
    'Read something on paper',
    'Lay out tomorrow\'s clothes',
    'Take a 20-minute nap with an alarm',
    'Write three things that went right today',
    'Dim the lights an hour before bed',
  ],
  'Lonely': [
    'Call someone instead of texting',
    'Go somewhere with people around: a café, library or gym',
    'Reply to the message you have been ignoring',
    'Look up a class or group you could join this month',
    'Write to someone you have lost touch with',
    'Cook for someone',
    'Plan a coffee with an old friend',
    'Tell someone you are proud of them',
  ],
  'Restless': [
    'Do 10 push-ups, then 10 more',
    'Go for a brisk 20-minute walk',
    'Clean the kitchen for 10 minutes on a timer',
    'Do the task you keep avoiding for five minutes',
    'Stretch for 10 minutes',
    'Work on your side project for 30 minutes',
  ],
  'Want to grow': [
    'Write your goals for next year',
    'Practice one skill for 30 minutes',
    'Read about something you are curious about',
    'Plan your perfect ordinary day',
    'Write who you want to be a year from now',
    'Delete one app you do not need',
    'Watch one long talk instead of short videos',
    'Write a note to your future self',
  ],
};

// ---------- 90-day notebook ----------

const notebookIntro =
    'A private 90-day notebook. Start with an honest audit, write a line each day, '
    'check in every 15 days, and compare where you end up with where you started. '
    'Everything stays on this phone.';

/// The opening audit: three honest questions, no blame.
const notebookAudit = [
  ['Where am I right now?', 'The honest version: money, health, emotions, what you actually do each day, and what you do just to feel busy.'],
  ['Where should I be?', 'The life you know you are capable of: your routine, your income, your health, how disciplined you want to be.'],
  ['How did I get here?', 'The decisions, patterns and excuses that led here, without blaming anyone but yourself.'],
];

class NotebookPhase {
  final String title;
  final String focus;
  final List<String> tasks;
  const NotebookPhase(this.title, this.focus, this.tasks);
}

const notebookPhases = [
  NotebookPhase('Month 1: Cut', 'Remove what holds you back.', [
    'Cut back social media to a set time',
    'Drop one bad habit completely',
    'Step back from one draining person or group',
    'Wake up at the same time every day',
    'Finish at least one important task every day',
  ]),
  NotebookPhase('Month 2: Foundation', 'Become someone you can count on.', [
    'Set a simple morning routine',
    'Set a simple evening routine',
    'Pick 3 daily non-negotiables and track them',
    'Follow the plan without bargaining with yourself',
  ]),
  NotebookPhase('Month 3: Raise the bar', 'Set clear standards and stretch.', [
    'Set a clear money goal',
    'Set a clear work or skill goal',
    'Set a personal growth goal',
    'Take on one new responsibility',
    'Add one harder habit',
  ]),
];

/// Every 15 days.
const notebookCheckIn = [
  'What have I done in the last 15 days to get closer to the life I want?',
  'What still holds me back?',
  'What will I change starting tomorrow?',
];

const notebookDailyPrompts = [
  'What did I do today that the future me would thank me for?',
  'Where did I keep my word to myself today?',
  'What pulled me off track, and what will I do differently?',
  'What am I avoiding?',
  'One honest sentence about today.',
  'What small win can I count today?',
  'Who did I want to be today, and was I?',
];
