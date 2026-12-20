// Content for the Speak tab. Tongue twisters are traditional; everything else is original.

class Drill {
  final String id;
  final String title;
  final String how;
  const Drill(this.id, this.title, this.how);
}

class Word {
  final String word;
  final String meaning;
  final String example;
  const Word(this.word, this.meaning, this.example);
}

const speakIntro =
    'Articulation is two skills: saying words clearly, and knowing what you mean '
    'before you say it. Ten minutes of practice a day builds both.';

// ---------- Daily drills ----------

const dailyDrills = [
  Drill('warmup', 'Warm up (1 minute)',
      'Lip trills (blow air through loose lips), hum up and down your range, a big yawn-sigh, and stretch your tongue out and side to side.'),
  Drill('twister', 'Tongue twister',
      'Say today’s twister five times: slowly and crisply first, then faster without losing any sounds.'),
  Drill('pen', 'Read aloud with the pen drill (2 minutes)',
      'Hold a clean pen or cork lightly between your front teeth and read a paragraph aloud, working hard to be understood. Then read it again without the pen and notice how clear it sounds.'),
  Drill('talk', 'One-minute talk',
      'Use the Talk tab: get a random topic, pick a structure, and speak for 60 seconds. Pause instead of filling.'),
  Drill('word', 'Use today’s word',
      'Use the word of the day once in a real conversation, message or note.'),
];

const tongueTwisters = [
  'Red leather, yellow leather.',
  'Unique New York, you know you need unique New York.',
  'She sells seashells by the seashore.',
  'Peter Piper picked a peck of pickled peppers.',
  'Toy boat. Toy boat. Toy boat.',
  'Irish wristwatch, Swiss wristwatch.',
  'Truly rural, truly rural.',
  'Six slippery snails slid slowly seaward.',
  'Big black bugs bleed blue black blood.',
  'A proper copper coffee pot.',
  'Fred fed Ted bread, and Ted fed Fred bread.',
  'Lesser leather never weathered wetter weather better.',
  'Which witch is which?',
  'The sixth sick sheik’s sixth sheep’s sick.',
  'Good blood, bad blood.',
  'Eleven benevolent elephants.',
  'Specific Pacific, specific Pacific.',
  'Thin sticks, thick bricks.',
  'Three free throws.',
  'Rolling red wagons.',
  'Black background, brown background.',
  'Mixed biscuits, mixed biscuits.',
  'Freshly fried flying fish.',
  'Kitchen chicken, kitchen chicken.',
];

// ---------- Talk ----------

class Structure {
  final String name;
  final List<String> parts;
  const Structure(this.name, this.parts);
}

const structures = [
  Structure('Point, reason, example, point', [
    'Point: say your answer in one sentence',
    'Reason: why you think so',
    'Example: one specific story or fact',
    'Point: say your answer again',
  ]),
  Structure('What, so what, now what', [
    'What: the situation or what happened',
    'So what: why it matters',
    'Now what: what should happen next',
  ]),
  Structure('Past, present, future', [
    'Past: how it used to be',
    'Present: how it is now',
    'Future: where it is going',
  ]),
  Structure('Problem, solution, benefit', [
    'Problem: what is wrong',
    'Solution: what you would do',
    'Benefit: what gets better',
  ]),
];

const talkTopics = [
  'The best advice you have ever been given.',
  'A skill everyone should learn before 25.',
  'Should phones be banned at dinner tables?',
  'The most underrated invention.',
  'Describe your ideal Saturday.',
  'Something you changed your mind about.',
  'Is it better to be early or exactly on time?',
  'A place you would show a visitor to your town.',
  'The best way to learn something new.',
  'A book, film or show everyone should see, and why.',
  'Explain how something you use every day works.',
  'What makes a good friend?',
  'Should everyone learn to cook?',
  'A small habit that improved your life.',
  'What would you do with an extra hour every day?',
  'Is social media good or bad for friendships?',
  'The hardest thing about your job or hobby.',
  'Explain your favorite hobby to someone who has never tried it.',
  'Cities or the countryside?',
  'The most useful thing you learned this year.',
  'What makes a great leader?',
  'Should schools teach money skills?',
  'A time you failed and what it taught you.',
  'The perfect meal, from start to finish.',
  'Is it better to specialize or to be good at many things?',
  'Something you would change about your town.',
  'Why people procrastinate, and how to stop.',
  'Describe a person who inspires you, without naming them.',
  'Should people work four days a week?',
  'What does success mean to you?',
  'The best purchase under fifty dollars you have made.',
  'Explain a complicated idea in under a minute.',
  'Is honesty always the best policy?',
  'The most important quality in a partner.',
  'What would you teach if you had to teach a class?',
  'Why you like the season you like.',
  'Convince me to try something you enjoy.',
  'A rule you live by.',
  'What makes a conversation great?',
  'Where you see yourself in five years.',
];

const fillerWords = ['um', 'uh', 'like', 'you know', 'so', 'basically', 'kind of', 'I mean'];

// ---------- Words ----------

const swapList = [
  ['very good', 'excellent, strong, reliable'],
  ['very bad', 'awful, poor, harmful'],
  ['very big', 'huge, vast, major'],
  ['very important', 'essential, critical, vital'],
  ['really tired', 'exhausted, drained'],
  ['thing / stuff', 'name the actual object, idea or task'],
  ['a lot', 'give the number or amount'],
  ['said', 'asked, explained, argued, admitted, promised'],
  ['went', 'walked, drove, rushed, wandered'],
  ['got', 'earned, bought, received, reached'],
  ['make a decision', 'decide'],
  ['have a discussion', 'discuss'],
  ['I just wanted to…', 'I wanted to…'],
  ['I kind of think…', 'I think…'],
  ['nice', 'kind, thoughtful, pleasant, generous'],
  ['interesting', 'surprising, useful, unusual, thought-provoking'],
  ['sorry to bother you', 'thanks for your time'],
  ['I\'ll try', 'I\'ll make it happen (only if you will)'],
  ['no problem', 'happy to help'],
  ['this is bad', 'this needs work'],
  ['you\'re wrong', 'I see it differently'],
  ['I don\'t know', 'I\'ll find out'],
  ['can you…?', 'would you be able to…?'],
  ['I hope', 'I\'m confident (when you are)'],
];

const words = [
  Word('candid', 'honest and direct, even when it is uncomfortable', 'I appreciate a candid answer more than a polite one.'),
  Word('concise', 'saying a lot in few words', 'Keep the update concise: three sentences at most.'),
  Word('coherent', 'clear, logical and easy to follow', 'Her plan was coherent from start to finish.'),
  Word('nuance', 'a small but important difference in meaning', 'The nuance is that he agreed with the idea, not the timing.'),
  Word('pragmatic', 'focused on what works in practice', 'Let’s be pragmatic and fix the biggest problem first.'),
  Word('succinct', 'brief and clearly expressed', 'He gave a succinct summary of a long meeting.'),
  Word('tangible', 'real and concrete; something you can point to', 'We need a tangible result by Friday.'),
  Word('plausible', 'seems reasonable or likely to be true', 'That is a plausible explanation, but let’s check.'),
  Word('compelling', 'convincing in a way that holds attention', 'She made a compelling case for moving the date.'),
  Word('meticulous', 'very careful about every detail', 'He is meticulous about his tools.'),
  Word('deliberate', 'done on purpose, carefully thought through', 'It was a deliberate choice to keep the menu small.'),
  Word('ambiguous', 'could be understood in more than one way', 'Her text was ambiguous, so I called to check.'),
  Word('ambivalent', 'having mixed feelings', 'I’m ambivalent about moving; there are good reasons both ways.'),
  Word('alleviate', 'to make something less severe', 'A short walk can alleviate stress.'),
  Word('mitigate', 'to reduce the harm or risk of something', 'Backups mitigate the risk of losing your work.'),
  Word('discern', 'to notice or understand something that is not obvious', 'It took a while to discern what she really wanted.'),
  Word('convey', 'to communicate an idea or feeling', 'His tone conveyed more than his words.'),
  Word('articulate', 'able to express ideas clearly (or to express them clearly)', 'She articulated the problem better than anyone.'),
  Word('elaborate', 'to add more detail (or detailed and complex)', 'Could you elaborate on the second point?'),
  Word('clarify', 'to make something easier to understand', 'Let me clarify what I meant earlier.'),
  Word('concede', 'to admit something is true, often reluctantly', 'I’ll concede that your route was faster.'),
  Word('consensus', 'general agreement among a group', 'We reached a consensus after an hour.'),
  Word('credible', 'believable and trustworthy', 'He is a credible source on engines.'),
  Word('diligent', 'hard-working and careful', 'She is diligent about following up.'),
  Word('feasible', 'possible to do in practice', 'Is a two-week deadline feasible?'),
  Word('foster', 'to encourage something to grow', 'Weekly game nights foster real friendships.'),
  Word('explicit', 'stated clearly, leaving no doubt', 'Be explicit about what you need.'),
  Word('implicit', 'suggested but not said directly', 'There was an implicit promise to help.'),
  Word('inevitable', 'certain to happen', 'Some mistakes are inevitable when learning.'),
  Word('pivotal', 'of crucial importance; a turning point', 'That conversation was pivotal for our friendship.'),
  Word('prudent', 'wise and careful about the future', 'It is prudent to keep some savings.'),
  Word('rationale', 'the reasoning behind a decision', 'Can you explain the rationale for the change?'),
  Word('reconcile', 'to restore friendship, or make two things fit together', 'They reconciled after a long talk.'),
  Word('redundant', 'no longer needed; repeating something unnecessarily', 'The second paragraph is redundant.'),
  Word('refine', 'to improve by making small changes', 'I refined my pitch after each call.'),
  Word('resilient', 'able to recover quickly from difficulty', 'Kids are often more resilient than we think.'),
  Word('scrutinize', 'to examine very closely', 'Scrutinize the contract before you sign.'),
  Word('subtle', 'so slight it is hard to notice', 'There was a subtle change in his tone.'),
  Word('tentative', 'not certain or fixed', 'We have a tentative plan for Saturday.'),
  Word('versatile', 'able to adapt to many uses', 'A cast-iron pan is incredibly versatile.'),
  Word('viable', 'capable of working successfully', 'Is this a viable business idea?'),
  Word('gauge', 'to estimate or judge', 'It is hard to gauge her mood over text.'),
  Word('inherent', 'a natural, built-in part of something', 'There is inherent risk in any new venture.'),
  Word('underscore', 'to emphasize', 'The delay underscores how much planning matters.'),
  Word('vivid', 'producing clear, strong images in the mind', 'He gave a vivid description of the trip.'),
  Word('profound', 'very great or deep', 'The book had a profound effect on me.'),
  Word('obscure', 'not well known, or hard to understand', 'He loves obscure bands from the 70s.'),
  Word('reluctant', 'unwilling and hesitant', 'I was reluctant to speak up at first.'),
  Word('sincere', 'genuine; meaning what you say', 'Her apology felt sincere.'),
  Word('composed', 'calm and in control', 'He stayed composed when the meeting got heated.'),
  Word('emphatic', 'said with force and clarity', 'Her answer was an emphatic yes.'),
  Word('poised', 'calm, confident and elegant', 'She was poised throughout the interview.'),
  Word('eloquent', 'fluent and persuasive in speaking', 'He gave an eloquent toast at the wedding.'),
  Word('assertive', 'confident and direct without being aggressive', 'Be assertive about your boundaries.'),
  Word('genuine', 'real and sincere', 'People respond to genuine interest.'),
  Word('insight', 'a deep understanding of something', 'Her feedback gave me real insight.'),
  Word('perspective', 'a particular way of seeing things', 'Travel changed my perspective on home.'),
  Word('contend', 'to argue or claim; or to deal with something difficult', 'I contend that we need more time.'),
  Word('endorse', 'to publicly support or approve', 'I fully endorse that plan.'),
  Word('hinder', 'to make something harder or slower', 'Clutter can hinder focus.'),
];
