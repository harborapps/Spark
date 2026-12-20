// All idea content lives here. Every line is original.

enum IdeaKind { hook, grow, create }

class Idea {
  final String id;
  final IdeaKind kind;
  final String tag; // life area for grow, prompt type for create, '' for hooks
  final String text;
  const Idea(this.id, this.kind, this.tag, this.text);
}

const growAreas = [
  'Physical',
  'Intellectual',
  'Emotional',
  'Social',
  'Occupational & financial',
  'Spiritual',
];

const createTypes = ['Project', 'Writing', 'Conversation', 'Try', 'Plans'];

const _hooks = [
  "There's one habit that quietly undoes everything else you do. I'll tell you what it is at the end.",
  "I almost didn't post this, and the reason why surprised even me.",
  "Most people get step three wrong. Here are steps one and two first.",
  "I tried this for 30 days. Day 12 is where everything changed.",
  "The advice everyone gives about this is half right. The missing half comes later.",
  "Three things I wish I'd known sooner. The last one costs nothing.",
  "Something happened last week that I still can't explain. Let me start from the beginning.",
  "Before you scroll: one question. Hold on to your answer, because it'll matter in a minute.",
  "I made a mistake that cost me a year. I'll show you how to skip it, but first, the setup.",
  "Here's a rule I broke on purpose, and what happened next.",
  "There's a reason the best people in any field do this one thing. It isn't talent.",
  "I asked five people the same question. Four said the same thing. The fifth changed my mind.",
  "This sounds backwards at first. Stay with me.",
  "Everyone notices the result. Nobody notices what happened the night before.",
  "I'm going to share the list, but the most important item isn't on it.",
  "If you only remember one thing from this, make it what I say right before I finish.",
  "It started with a note I found in an old notebook.",
  "Two people started in the same place. One quit, one didn't. The difference was small and strange.",
  "Here's the question I ask before every big decision. First, why I started asking it.",
  "You're probably doing this right now without noticing.",
  "I'll give you the shortcut, but you need to hear why it works or it won't.",
  "The worst advice I ever got turned out to be useful, just not how anyone expected.",
  "There are two kinds of people when things go wrong. By the end you'll know which one you are.",
  "I timed how long this takes. The number is not what you think.",
  "Nobody warned me about the hardest part. It isn't the beginning.",
  "Here's what changed when I stopped doing one thing every morning.",
  "Three clues. See if you can guess the answer before I reveal it.",
  "I said no to something big this year. Here's what I said yes to instead.",
  "This started as an experiment I expected to fail.",
  "The fix took five minutes. Finding it took months. Let me save you the months.",
  "There's one small word I stopped using, and people started treating me differently.",
  "Think of the last time you felt truly focused. Hold that, because here's what was really going on.",
  "I kept one promise to myself for a year. It wasn't the one I expected to keep.",
  "Some of you will disagree with point two. Wait for point three.",
  "Here's a story with a twist. The twist is about you.",
  "The answer is simple. Getting there wasn't. Here's the path.",
  "I have a question I can't answer yet. Help me think it through by the end of this.",
  "There's a moment in every project where most people quit. I'll show you how to spot it coming.",
  "It took one conversation to change how I see this. Here's how it started.",
  "Let me tell you what I found, then what I almost missed.",
];

const _grow = {
  'Physical': [
    'Take a 10-minute walk without your phone.',
    'Drink a full glass of water before your next meal.',
    'Do 10 slow squats, focusing on form.',
    'Go to bed 20 minutes earlier tonight.',
    'Stretch your neck and shoulders for 3 minutes.',
    'Take the stairs every time today.',
    'Add one extra serving of vegetables today.',
    'Stand up and move for 2 minutes every hour this afternoon.',
    "Walk for an hour today with no phone.",
    "If you sit a lot, stretch your hips and chest for 5 minutes.",
    "Take a 10-minute walk right after dinner.",
    "Get outside into daylight within an hour of waking up.",
    "Swap one sugary drink for water today.",
    "Eat a real meal tonight instead of whatever is fastest.",
  ],
  'Intellectual': [
    "Read 10 pages of a book you've been putting off.",
    'Learn one new word and use it today.',
    'Watch a short lecture on a topic you know nothing about.',
    "Write down one question you're curious about, then look up the answer.",
    'Explain something you learned recently to someone else.',
    'Solve a puzzle or brain teaser.',
    'Spend 15 minutes practicing a skill you want to improve.',
    'Summarize the last thing you read in three sentences.',
    "Learn one new recipe and cook it this week.",
    "Find a tutorial for something you have always wanted to learn, and try the first step.",
    "Write down one story-worthy moment from today.",
    "Read 5 pages before bed instead of scrolling.",
    "Write a list of ten things you are curious about.",
    "Pick one idea you learned recently and use it within 48 hours.",
  ],
  'Emotional': [
    'Write down three things that went right today.',
    "Name the strongest feeling you've had today, and what caused it.",
    'Take five slow breaths before reacting to the next frustration.',
    'Write a short note forgiving yourself for one mistake.',
    'Spend 10 minutes doing something only because you enjoy it.',
    'Notice one negative thought today and rewrite it more fairly.',
    'Sit quietly for 5 minutes with no screen, music or reading.',
    "Write about something that's worrying you, then one step you can take.",
    "When you feel anxious, write down exactly what is bothering you.",
    "Write three lines about your day before bed.",
    "Do a 3-minute night audit: what you finished, your hardest moment, what you will do tomorrow.",
    "Spend 20 minutes with no music, podcast or screen and let your thoughts settle.",
    "Start a proof list and add one small win to it.",
    "Catch one harsh thought today and rewrite it the way a good coach would say it.",
  ],
  'Social': [
    "Message someone you haven't talked to in a while.",
    'Ask someone a question and listen to the full answer without interrupting.',
    'Thank someone for something specific they did.',
    'Compliment someone on their effort, not their looks.',
    'Put your phone away during your next conversation.',
    "Ask a friend how they're really doing, and wait for the real answer.",
    'Introduce yourself to someone new.',
    'Remember one detail someone tells you and bring it up next time.',
    'Learn three new names today and use each one before you leave.',
    'In your next disagreement, explain their side back to them before giving yours.',
    'Listen for a full minute without planning your reply.',
    'Go back to the same place at the same time this week and say hi to someone you saw last time.',
    "Call someone instead of texting them.",
    "Text a friend you miss and suggest a specific plan.",
    "Call a parent or relative just to catch up.",
    "Say something good about someone who is not in the room.",
    "Offer a friend two plan options and let them pick.",
    "Arrive 10 minutes early to your next plan.",
  ],
  'Occupational & financial': [
    'Write down every purchase you make today.',
    "Cancel one subscription you don't use.",
    "Spend 20 minutes on the task you've been avoiding.",
    'Set one clear goal for this week at work or school.',
    'Learn one shortcut that saves you time.',
    'Move a small amount into savings today.',
    'Clean up your workspace for 10 minutes.',
    'Ask for feedback on something you made.',
    "Prepare tomorrow in 10 minutes: clothes, bag and a short list.",
    "Close five small open loops: replies, bookings, quick fixes.",
    "Work for just 5 minutes on the task you are avoiding.",
    "Check that you can recover your main email account if you lose your phone.",
    "Put your insurance details, key contacts and bill dates in one place.",
    "Write a stop-doing list of three things that cost more than they give.",
  ],
  'Spiritual': [
    'Write down the three values that matter most to you.',
    'Ask yourself tonight: did today match what I care about?',
    'Spend 10 minutes outside just noticing what is around you.',
    'Do one kind thing without telling anyone.',
    'Write what you hope people will say about you in 10 years.',
    'Pick one of your values and act on it on purpose today.',
    'Think about something bigger than yourself that gives your life meaning.',
    "Write down one thing you're grateful for, and why.",
    "Write down what you would fight for.",
    "Describe one ordinary good day a year from now.",
    "Ask yourself: what am I pretending not to know?",
    "Write a short letter to the person you will be next year.",
    "Write a one-paragraph anti-vision: your life in five years if nothing changes.",
    "Ask yourself: if my younger self saw how I live now, what would they be proud of?",
  ],
};

const _create = {
  'Project': [
    'Build a tiny website about one thing you know well.',
    'Make a playlist that tells a story in order.',
    'Invent a game that uses only a deck of cards and some coins.',
    'Redesign the label of something in your kitchen.',
    'Make a short video using only five shots.',
    'Build something useful out of cardboard.',
    'Make a one-page guide to your town for a visitor.',
    'Take one photo of the same spot every day for a week.',
    'Sketch an app idea on paper: just three screens.',
    'Turn an old object into something new.',
  ],
  'Writing': [
    'Write a story that begins with a phone call at 3 a.m.',
    'Describe your morning as if it were a nature documentary.',
    "Write a letter from a pet's point of view.",
    'Write a six-word story about starting over.',
    'Write the opening of a story where gravity stops for one second every day.',
    'Write a conversation between two strangers stuck in an elevator.',
    'Write a dramatic review of a completely ordinary object.',
    'Write a short poem using only words found on food packaging.',
    'Retell a fairy tale set in the year 2200.',
    'Write step-by-step instructions for something impossible.',
  ],
  'Conversation': [
    "Ask: what's a skill you'd learn if time didn't matter?",
    "Ask: what's something you changed your mind about?",
    "Ask: what's the best advice you ignored?",
    "Ask: what's a small thing that always makes your day better?",
    'Ask: if you could master one thing overnight, what would it be?',
    "Ask: where feels like home that isn't your home?",
    "Ask: if there were a small museum about your life, what would be in the first room?",
    "Ask: what would your younger self think of you now?",
    "Ask: what's a passion you rarely tell people about?",
    "Ask: what's your favorite moment from the last year, and how does it feel to think about it now?",
    "Ask: what's something you'd love to get better at but haven't started?",
    "Ask: what's the best thing that happened to you this week?",
    "Ask: what's a place you'd go back to in a heartbeat?",
    "Ask: what's something people usually get wrong about you?",
    "Ask: what's a small thing someone did for you that you still remember?",
    "Ask on a date: out of 10, how's this going, and what would make it a 10?",
    "Ask: what's a belief you held strongly five years ago that you've dropped?",
    "Ask: what made you smile today?",
    'Ask: what were you obsessed with as a kid?',
    "Ask: what's something you're proud of that few people know about?",
    'Ask: what would you do with one extra hour every day?',
    "Ask: what's a rule you live by?",
  ],
  'Try': [
    "Cook a dish from a country you've never visited.",
    'Take a different route home.',
    'Spend one evening with no screens.',
    'Learn three phrases in a new language.',
    'Go to a library and pick a book at random.',
    'Try drawing with your other hand.',
    "Visit somewhere within 10 miles you've never been.",
    'Write only with pen and paper for a day.',
    'Get up early and watch the sunrise.',
    'Try a new kind of exercise for 15 minutes.',
  ],
  'Plans': [
    'Invite two people from your weekly group to grab food right after.',
    'Host a Sunday cookout and tell everyone to bring one friend.',
    'Plan a morning hike with breakfast after, and invite a small group.',
    'Start a monthly board-game night at your place.',
    'Ask someone you keep seeing at your regular spot to try a new coffee place with you.',
    'Organize a volunteer morning for a few friends, then lunch together.',
    'Invite a few people to a free outdoor concert, market or festival this week.',
    'Host a build night: everyone brings a small project to work on together.',
    'Plan a cooking night where each person brings one ingredient.',
    'Suggest a walk instead of a sit-down coffee for an easy one-on-one.',
    'Invite a group to a trivia night and order the best non-alcoholic drinks there.',
    'Set up a pickup game in the park and post an open invite.',

  ],
};

final List<Idea> allIdeas = () {
  final list = <Idea>[];
  for (var i = 0; i < _hooks.length; i++) {
    list.add(Idea('h$i', IdeaKind.hook, '', _hooks[i]));
  }
  _grow.forEach((area, items) {
    for (var i = 0; i < items.length; i++) {
      list.add(Idea('g${growAreas.indexOf(area)}_$i', IdeaKind.grow, area, items[i]));
    }
  });
  _create.forEach((type, items) {
    for (var i = 0; i < items.length; i++) {
      list.add(Idea('c${createTypes.indexOf(type)}_$i', IdeaKind.create, type, items[i]));
    }
  });
  return list;
}();
