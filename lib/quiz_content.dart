// Quiz questions for the People program. Each question has one correct
// answer and three wrong ones, usually the opposite or a common mistake.

class QuizQ {
  final String prompt;
  final String correct;
  final List<String> wrong; // exactly 3
  final String explain;
  const QuizQ(this.prompt, this.correct, this.wrong, this.explain);
}

class QuizSet {
  final String id;
  final String title;
  final int tab; // index of the matching People tab
  final List<QuizQ> questions;
  const QuizSet(this.id, this.title, this.tab, this.questions);
}

const quizSets = [
  QuizSet('start', 'The big idea', 0, [
    QuizQ('What is the one rule the whole program runs on?', 'Never fake the life', [
      'Always show your best side, even if you have to stage it',
      'Post as often as possible so people see you',
      'Keep your real life private until the first date',
    ], "Every post, conversation and plan should be something you'd actually do anyway."),
    QuizQ('What does the program have you spend most of your effort on?', 'Building the life itself', [
      'Perfecting your opening lines',
      'Growing your follower count',
      'Going out to bars more often',
    ], 'Most effort goes into the life, a little into letting people see it, and a small amount into invitations.'),
    QuizQ('How are you meant to meet women in this program?', 'Through your real life, where they get to know you first', [
      'By approaching as many strangers as possible',
      'Mostly through dating apps',
      'At bars and clubs on weekends',
    ], 'The idea is to let women who share your values come to know you before you ask them out.'),
    QuizQ('How many engines does the program run on?', 'Four: foundations, social engine, visibility, invitations', [
      'One: confidence',
      'Two: looks and money',
      'Six: one for each day you go out',
    ], 'The four engines run in that order of priority.'),
    QuizQ('Which engine comes first in priority?', 'Foundations', [
      'Invitations',
      'Visibility',
      'Social media growth',
    ], 'The daily habits come first, because everything else rests on them.'),
    QuizQ('How long is the program?', '12 weeks, in three phases of four', [
      '30 days, all at once',
      'One weekend bootcamp',
      'A full year before you ask anyone out',
    ], 'Build the base, get known, then start inviting.'),
    QuizQ('What role does sobriety play?', 'It keeps you sharp and makes you the dependable one in any group', [
      "It's optional and doesn't affect anything",
      'It means you should avoid all social events',
      'You should hide it so you fit in',
    ], 'Sobriety is part of the foundation, not a reason to stay home.'),
    QuizQ("What's the bar-and-app model's main problem, according to the program?", 'It asks you to sell yourself to strangers in bad conditions', [
      "It's too slow and needs more effort",
      "It's the best way to meet values-aligned women",
      'It works fine if you drink enough',
    ], 'The program flips this: build a life, let people see it, then invite.'),
  ]),
  QuizSet('foundations', 'Foundations', 1, [
    QuizQ('Why do daily habits matter more than lines or tactics?', 'Attraction is mostly a read of how you live: energy, steadiness and direction', [
      'Women judge mostly on what you say in the first minute',
      'Habits only matter for your health, not for meeting people',
      'Good lines can cover for a messy life',
    ], 'Energy, steadiness and direction come from daily habits.'),
    QuizQ("What's the point of a fixed wake time?", 'It steadies sleep, energy and mood, and the other habits build on it', [
      "It doesn't matter as long as you get enough sleep",
      'Sleeping in on weekends helps you recover',
      'It mainly helps you get more done at work',
    ], "It's the anchor habit."),
    QuizQ('How many daily non-negotiables should you pick?', 'Four, and keep them for 12 weeks', [
      'As many as you can think of',
      'None. Just go with the flow',
      'A new set every week',
    ], 'Four habits kept consistently beat ten habits dropped by week two.'),
    QuizQ('How often does the program say to train?', '4 times a week, plus a daily walk', [
      'Once a month',
      'Twice a day, every day',
      'Only when you have a date coming up',
    ], 'Consistent training builds the physical confidence people notice.'),
    QuizQ('Why have a go-to non-alcoholic drink order?', 'So you can stay social and sober without awkwardness', [
      'So you can avoid going out at all',
      'To hide that you are sober',
      "It isn't needed if you skip social events",
    ], 'Soda and lime or an NA beer lets you be in the room without drinking.'),
    QuizQ('How many good everyday outfits should you have?', 'About five that fit well', [
      'One outfit worn every day',
      'Thirty, so you never repeat',
      "Clothes don't matter",
    ], 'A small, well-fitting wardrobe covers first impressions in person and in photos.'),
    QuizQ('Why keep your home clean and guest-ready?', 'So you can say yes to hosting anytime', [
      'So you never have to leave it',
      "It doesn't matter if you always go out",
      'Only to impress a date once',
    ], 'Hosting is a big part of the social engine.'),
    QuizQ('Why does one real conversation a day matter?', 'Social skill is a muscle, and daily reps make talking to anyone feel normal', [
      'It wastes time you could spend on yourself',
      'You should save your conversations for women only',
      'Talking more makes you seem needy',
    ], 'Small daily reps make bigger conversations easier.'),
    QuizQ('What builds confidence that holds up?', "Keeping promises to yourself, so it rests on what you've actually done", [
      'Repeating affirmations without changing anything',
      'Getting compliments from strangers',
      'Pretending until people believe it',
    ], 'Real confidence is earned by keeping your word to yourself.'),
  ]),
  QuizSet('social', 'Social engine', 2, [
    QuizQ('How should you treat your three weekly regulars?', 'Same day, same time, every week', [
      'Try a new place every week to meet more people',
      'Go whenever you feel like it',
      'Go once, and only return if you met someone',
    ], 'Showing up consistently is the whole trick.'),
    QuizQ("What's the mere-exposure effect?", 'People tend to like whoever they see often', [
      'People get tired of you if they see you too often',
      'First impressions can never be changed',
      'People only remember loud strangers',
    ], "Each time you show up, you're a little less of a stranger."),
    QuizQ('How many names should you learn per visit?', 'Three, and use them next time', [
      "None, so you don't come on too strong",
      "Only the names of women you're interested in",
      'As many as possible, even if you forget them',
    ], 'Using names next time makes people feel known.'),
    QuizQ('How do you get known fast at a regular?', 'Help out: set up, bring snacks, organize', [
      'Stand in the back and observe',
      'Show up late and leave early',
      'Only talk to the most popular person there',
    ], 'People who pitch in get known fast.'),
    QuizQ('Which mix of regulars does the program suggest?', 'One active, one purpose-driven, one social or creative', [
      'Three bars on different nights',
      'Three gyms',
      'Only online groups',
    ], 'Different kinds of places bring different people into your life.'),
    QuizQ('When do you start hosting?', 'From week 5, once a month', [
      'Week 1, every night',
      'Never. Only attend other people\'s events',
      'Only after you have a girlfriend',
    ], 'Phase 2 is about getting known, and hosting is a big part of it.'),
    QuizQ('Who should you invite to your events?', 'Guys and women, and tell everyone to bring a friend', [
      "Only women you're interested in",
      'Only your closest friends, no plus-ones',
      'Strangers from the internet',
    ], '"Bring a friend" is how friends of friends meet you.'),
    QuizQ('What should you tell 3–5 trusted friends?', "That you're open to meeting someone, and what you value", [
      'Nothing. Keep it secret',
      'That you only want to meet models',
      'To set you up with anyone available',
    ], 'Many good relationships start through people we already know.'),
    QuizQ('Why do friendships form at weekly regulars?', 'They give you many hours together and regular contact', [
      'Because people there are lonely',
      'Because you only need one meeting',
      "They don't; regulars are only for exercise",
    ], 'Time and repeated contact are what build friendships.'),
  ]),
  QuizSet('visibility', 'Visibility', 3, [
    QuizQ('How much time does the weekly visibility routine take?', 'About 20 minutes, on Sunday', [
      'An hour every day',
      'None. Post only when inspired',
      'A full weekend once a month',
    ], 'Pick photos, post, then reply and follow back.'),
    QuizQ('Which of these belongs in your posts?', 'You with friends and groups', [
      'Gym-mirror flexing',
      'Venting and political fights',
      'Flashing money or cars',
    ], 'Share doing things, friends, progress and community.'),
    QuizQ('What kind of profile photo should you use?', 'A clear, smiling, recent photo with your face visible', [
      'A group photo where it is hard to tell which one is you',
      'A photo in sunglasses from five years ago',
      'A picture of your car',
    ], 'People want to see who they would be meeting.'),
    QuizQ('Who should you connect with on social?', "People you've met in person", [
      'As many random strangers as possible',
      'Only influencers',
      'Nobody. Keep it private',
    ], 'The profile supports your real-life circle, not a stranger audience.'),
    QuizQ('Why does an honest profile help an invitation?', "It answers \"who is this guy?\" before she asks, so saying yes feels less risky", [
      'It replaces the need to ever invite anyone',
      'It makes you look more impressive than you are',
      "It doesn't help; profiles don't matter",
    ], 'Most people look someone up before saying yes to a plan.'),
    QuizQ('What should you do with old party-era posts?', 'Clear them out', [
      'Pin them to the top',
      'Post more like them',
      'Leave them; nobody scrolls back',
    ], "They don't match the life you're showing now."),
    QuizQ('How should you respond when a woman replies to a story?', 'Be friendly and ask a question back, like chatting at a party', [
      'Ignore it so you seem busy',
      'Ask her out in your very first reply',
      'Send a long message about yourself',
    ], 'If it flows for a few messages, invite her.'),
    QuizQ('How should you use open-loop hooks in posts?', 'To start an honest conversation, then close the loop', [
      'Never close the loop, to keep her hanging',
      'Make up stories that never happened',
      'Use them in every message to control the conversation',
    ], 'A loop you never close starts to feel like a tactic.'),
    QuizQ('How does a full, honest profile act as a filter?', 'Women who like that life lean in, and the others move on', [
      'It attracts everyone equally',
      'It scares everyone away',
      "It doesn't filter at all",
    ], 'Showing your real life draws people who want that life.'),
  ]),
  QuizSet('invitations', 'Invitations', 4, [
    QuizQ("What's the invitation formula?", "Something you're doing + a specific time + an easy out", [
      'Keep it vague: "We should hang out sometime"',
      'A big special plan + persistence until she says yes',
      'Wait for her to ask you first',
    ], 'A specific plan is easy to say yes to.'),
    QuizQ('What do you do if she gives a vague answer?', 'Take it as a no, stay friendly and move on', [
      'Keep asking until you get a clear yes',
      'Stop going to that regular spot',
      'Ask her friends what she meant',
    ], 'Ask once. A no or a vague answer means no.'),
    QuizQ('Why include an easy out?', 'It takes the pressure off, so her answer is honest', [
      'So you have an excuse to cancel',
      "It makes you look like you don't care",
      "It isn't needed if you're confident",
    ], 'Low pressure gets you real answers.'),
    QuizQ('Why invite her to something you were already doing?', 'It shows your real life and keeps you from seeming needy', [
      'So you can bail if she says no',
      "So it's cheaper",
      'It looks more impressive than a real date',
    ], 'The plan happens either way, which takes the weight off her answer.'),
    QuizQ('After one or two group hangs, what comes next?', 'Ask her out one-on-one so your intent is clear', [
      'Keep it group-only for months',
      'Wait for her to make the first move',
      'Tell her friends you like her',
    ], "Don't hide your intent for weeks."),
    QuizQ('Which values-filter question checks for drama?', 'How does she treat servers, friends and exes?', [
      'How many followers does she have?',
      'What car does she drive?',
      'How much does she drink?',
    ], 'You are listening for kindness and accountability.'),
    QuizQ('What should you listen for when she reacts to your sobriety?', 'Respect, not pressure to drink', [
      'Whether she will drink for both of you',
      "Nothing. It's not worth noticing",
      'Whether she thinks it is boring',
    ], 'A partner should respect your standards.'),
    QuizQ('When should you say whether you want something serious or casual?', 'Early', [
      'Never',
      'After a year together',
      'Only if she asks directly',
    ], 'Being honest early saves both of you time.'),
    QuizQ('After a good date, when should you follow up?', 'Within 24 hours, with a specific next plan', [
      'Wait a week so you seem busy',
      'Never. Let her reach out',
      'Only if she texts first',
    ], 'A quick, specific follow-up shows real interest.'),
    QuizQ('Why keep your regulars comfortable when inviting?', "So you can still show up there if it doesn't work out", [
      'So she feels pressured to say yes',
      'It does not matter if things get awkward',
      'So you can ask everyone there out',
    ], 'Your social life should survive a no.'),
  ]),
  QuizSet('roadmap', '12-week roadmap', 5, [
    QuizQ('What is Phase 1 called?', 'Build the base (weeks 1–4)', [
      'Invite (weeks 1–4)',
      'Get known (weeks 1–4)',
      'Party (weeks 1–4)',
    ], 'You start with habits, regulars and profile setup.'),
    QuizQ('What is Phase 2 called?', 'Get known (weeks 5–8)', [
      'Build the base (weeks 5–8)',
      'Rest (weeks 5–8)',
      'Date as much as possible (weeks 5–8)',
    ], 'Volunteering, hosting and connecting.'),
    QuizQ('What is Phase 3 called?', 'Invite (weeks 9–12)', [
      'Build the base (weeks 9–12)',
      'Quit (weeks 9–12)',
      'Go back to apps (weeks 9–12)',
    ], 'This is when one-on-one invitations begin.'),
    QuizQ('What happens in week 1?', 'Pick your non-negotiables and go to the first of each regular', [
      'Ask out the first woman you meet',
      'Host a big party',
      'Spend the week planning without acting',
    ], 'Start the habits and show up.'),
    QuizQ('When do you do the profile setup?', 'Week 2', [
      'Week 12',
      'Before you build any habits',
      'Never',
    ], 'Week 2, alongside the haircut and wardrobe reset.'),
    QuizQ('When do you host your first small event?', 'Week 6', [
      'Week 1',
      'Week 12',
      'Only after your first date',
    ], 'You have a few weeks of regulars behind you by then.'),
    QuizQ('When do you make your first one-on-one invitation?', 'Week 9', [
      'Week 1',
      'Week 3',
      'Never; let her ask',
    ], 'After weeks of being known, the ask feels natural.'),
    QuizQ('What happens in week 4?', "First weekly review: keep what works, swap a regular you dread", [
      'Quit the program if nothing has happened',
      'Double every habit',
      'Delete your profile',
    ], 'Adjust early so you can keep going.'),
    QuizQ('What do you do in week 12?', 'Full review, then set your next 12 weeks', [
      'Stop all the habits',
      'Celebrate and go back to old routines',
      'Start over from scratch with no review',
    ], 'The program is meant to keep going.'),
  ]),
  QuizSet('scorecard', 'Scorecard', 6, [
    QuizQ('What should you track on the scorecard?', 'Effort: showing up, names, conversations, invitations', [
      'Outcomes: how many women said yes',
      'Followers and likes',
      'Nothing. Tracking makes it feel forced',
    ], 'You control showing up, not who says yes.'),
    QuizQ('When do you fill in the scorecard?', 'Every Sunday', [
      'Once at the end of 12 weeks',
      'Only after a good week',
      'Every hour',
    ], 'It pairs with the Sunday visibility routine.'),
    QuizQ("What's the weekly target for non-negotiables?", '6 of 7 days', [
      '1 of 7 days',
      'Only weekdays',
      'Perfect 7 of 7 or the week is a fail',
    ], 'High consistency, with room for one off day.'),
    QuizQ('How many regulars should you attend each week?', '3', [
      '0',
      '10',
      'Only when you feel like it',
    ], 'One visit to each of your three regulars.'),
    QuizQ('How many new names should you aim to learn each week?', '5 or more', [
      'None',
      'Exactly one',
      '100',
    ], 'Three per visit adds up fast.'),
    QuizQ('How many real conversations should you aim for each week?', '7 or more', [
      'One a month',
      'None. Texting counts instead',
      'Only with women',
    ], 'About one a day.'),
    QuizQ('When do invitations start counting on the scorecard?', 'From week 8', [
      'Week 1',
      'Never',
      'Week 12 only',
    ], 'Phase 2 ends with group invitations.'),
    QuizQ('Which is one of the review questions?', 'Where did I feel most like myself?', [
      'How can I look more impressive than I am?',
      'Who rejected me this week?',
      'How many likes did I get?',
    ], 'The questions look for what to keep and what to drop.'),
  ]),
  QuizSet('videos', 'Videos', 7, [
    QuizQ('How should you use the masterclass videos?', 'Alongside the program, not instead of it', [
      'Instead of the program',
      'Binge them all before starting anything',
      'Ignore the program once you watch them',
    ], 'They supplement the habits and actions.'),
    QuizQ('Which video fits Foundations in weeks 1–4?', 'Unshakable confidence & masculine energy', [
      'How to be a masterful lover',
      'Escape the friend zone',
      'How to date online',
    ], 'Watch it while you build your daily habits.'),
    QuizQ('Where does real confidence come from, per the notes?', 'Keeping the daily habits', [
      'Watching a 2-hour video',
      'Reprogramming your mind on autopilot',
      'Faking it until people believe it',
    ], 'Ignore the "autopilot" claims.'),
    QuizQ('Why watch the online dating class if you skip apps?', 'Its photo and bio tips help your profile setup', [
      'To go back on dating apps',
      'To learn how to swipe faster',
      "There's no reason to watch it",
    ], 'It fits week 2.'),
    QuizQ('When should you watch "Escape the friend zone"?', 'Weeks 8–9, before your first one-on-one ask', [
      'Week 1',
      'After a breakup',
      'Never',
    ], 'It helps you move from familiar to romantic clearly.'),
    QuizQ('When does "How to be a masterful lover" fit?', "Later, once you're dating someone", [
      'Week 1, before anything else',
      'Before your first conversation at a regular',
      'Instead of the Invitations tab',
    ], "It's not about meeting people."),
    QuizQ('What should you expect from the free "book a call" offer?', 'A pitch for paid coaching', [
      'A completely free coaching program',
      'A guaranteed girlfriend',
      'Nothing at all',
    ], "Go in knowing what you want, and don't decide on the call."),
    QuizQ('How should you treat hype claims like "biological level" in the videos?', 'Skip the hype and keep the ideas you can use', [
      'Take them literally',
      'Stop watching at the first claim',
      'Repeat them to women you meet',
    ], 'Pull out the useful one or two ideas.'),
  ]),
  QuizSet('course', 'Relationships course', 8, [
    QuizQ('Which plan is most likely to actually happen?', '"Thursday at 6, the coffee place on Main"', [
      '"We should hang out sometime"',
      '"Let me know when you\'re free"',
      '"Maybe coffee one of these days?"',
    ], 'Specific, easy plans are easy to say yes to and easy to keep.'),
    QuizQ('She cancels twice without offering another time. What does it usually mean?', 'A polite no, so stay friendly and step back', [
      'Keep asking until she says yes',
      'She is testing you, so push harder',
      'Stop speaking to her at your regulars',
    ], 'Interest shows up as effort, like offering a new time.'),
    QuizQ('What is the best kind of compliment when flirting?', 'A specific one about a choice she made', [
      'A comment about her body',
      'The same line you use on everyone',
      'None, because compliments look weak',
    ], 'Notice something she chose, then ask about it.'),
    QuizQ('What makes the easiest conversation opener?', 'Something you both share in the moment', [
      'A memorized pickup line',
      'A joke at her expense',
      'Telling her your accomplishments first',
    ], 'The place, the event or the task gives you a natural start.'),
    QuizQ('How should you read body language?', 'Look for several signs together and changes over time', [
      'Trust any single gesture, like crossed arms',
      'Ignore it completely',
      'Treat a smile as a yes',
    ], 'One gesture means little; clusters tell you more.'),
    QuizQ('Where does confidence that holds up come from?', 'Keeping promises to yourself', [
      'Acting like you never feel nervous',
      'Looking more successful than you are',
      'Getting approval from strangers',
    ], 'It rests on evidence of what you have done.'),
    QuizQ('You think she might be interested. What should you do?', 'Make a clear, easy invitation and accept her answer', [
      'Assume the signals mean yes',
      'Wait for her to ask you out',
      'Hint for weeks without asking',
    ], 'Signals are hints, not permission. Her answer is what counts.'),
    QuizQ('When is the best time to ask for her number?', 'When there is a plan to send her details about', [
      'Right after saying hello',
      'Only at the end of the night at a bar',
      'Never, just wait to run into her',
    ], 'A number tied to a real plan has somewhere to go.'),
    QuizQ('What does "building real value" mean here?', 'A life with direction, trust and kindness', [
      'Flashing money and acting aloof',
      'Winning status games',
      'Pretending not to care',
    ], 'Status games attract people who play status games.'),
    QuizQ('What helps most after a breakup?', 'Keeping your routine and regulars, and muting her socials', [
      'Checking her profile every day',
      'Jumping straight into dating to forget',
      'Staying home and avoiding everyone',
    ], 'Your habits give you structure while it hurts.'),
  ]),
  QuizSet('m_read', 'Reading people', -1, [
    QuizQ('What is the most honest signal of interest?', 'Effort: starting conversations, asking back, proposing plans, showing up', [
      'Lots of emojis and “haha”',
      'How fast they reply to one message',
      'Whether they say “we should hang out”',
    ], 'Words are cheap; effort costs time.'),
    QuizQ('Who is more interested: short texts with a plan, or warm texts with no plan?', 'Short texts that propose a plan', [
      'Warm texts with no plan',
      'They are exactly the same',
      'Neither; texting tells you nothing',
    ], 'Proposing a time is investment. Warm words alone are not.'),
    QuizQ('She takes a day to reply once. What should you do?', 'Treat it as noise and look at the pattern over weeks', [
      'Ask if she is mad at you',
      'Send two more messages to keep it going',
      'Decide she has lost interest',
    ], 'One moment is noise; a pattern is information.'),
    QuizQ('What counts as a real pattern?', 'Three or four signs pointing the same way over a few weeks', [
      'One late reply',
      'A single dry conversation',
      'Your gut feeling in the moment',
    ], 'Judge the trend, not the latest message.'),
    QuizQ('In person, what usually signals comfort?', 'A cluster: facing you, asking follow-ups, staying longer than planned', [
      'Crossed arms alone',
      'One glance in your direction',
      'Being polite to everyone',
    ], 'Clusters and changes over time beat single gestures.'),
    QuizQ('You think she is interested. Does that mean touch is welcome?', 'No. Interest is never permission; contact should be clearly welcome, and asking is fine', [
      'Yes, signals are enough',
      'Yes, if she laughed at your joke',
      'Only if her friends say so',
    ], 'Signals are hints, never permission.'),
    QuizQ('What does keeping your phone out of sight say?', '“I’m interested in you, you have my attention”', [
      '“I’m too busy for this”',
      'Nothing; people don’t notice',
      '“I’m nervous”',
    ], 'People read your signals as much as you read theirs.'),
    QuizQ('You feel nervous in a conversation. What helps?', 'Saying so lightly; honesty is disarming', [
      'Hiding it by acting aloof',
      'Leaving immediately',
      'Talking faster to fill the silence',
    ], 'A relaxed admission takes the pressure off both of you.'),
  ]),
  QuizSet('m_plans', 'From texting to real life', -1, [
    QuizQ('What is texting for, in this course?', 'A little banter and logistics on the way to meeting in person', [
      'The main way to build a relationship',
      'Long deep conversations every night',
      'Testing someone before you ever meet',
    ], 'Texting is the hallway; time together is the room.'),
    QuizQ('A text conversation is going great. What should you do?', 'Suggest meeting up with a specific plan', [
      'Keep it going for hours',
      'Stop replying so you seem busy',
      'Wait until she suggests meeting',
    ], 'A great conversation is the moment to invite.'),
    QuizQ('She hasn’t answered your last message. What now?', 'Wait. Don’t send a second message until she answers', [
      'Send a follow-up every few hours',
      'Ask if you did something wrong',
      'Send a long message explaining yourself',
    ], 'Leave room for her to invest.'),
    QuizQ('Which invite is strongest?', '“I’d like to take you to dinner Friday. Are you in?”', [
      '“Sorry if this is weird, but maybe dinner sometime? No pressure lol”',
      '“We should do something sometime”',
      '“If you ever want to, I guess we could hang out”',
    ], 'One clear sentence, no apology, easy to answer.'),
    QuizQ('What is a “reassurance loop”?', 'Repeatedly asking things like “are we good?” after slow replies', [
      'A healthy way to stay close',
      'Confirming plans the day before',
      'Asking follow-up questions',
    ], 'It signals anxiety and hands your mood to someone else.'),
    QuizQ('How should you bring up defining the relationship?', 'Talk about your feelings and ask a real question, ideally in person', [
      'Accuse her of not texting first',
      'Give an ultimatum',
      'Hint for months and hope she says it',
    ], 'About you, not their behavior, with a real question.'),
    QuizQ('Little was ever said and things are fading. How do you step back?', 'Quietly stop initiating and stay friendly', [
      'Send a long angry message',
      'Ghost her at your shared regulars',
      'Ask her friends to tell her',
    ], 'Quiet exits fit when nothing much was said.'),
    QuizQ('After stepping back, how do you act at shared regulars?', 'Polite and normal, so your social life survives', [
      'Stop going for good',
      'Avoid eye contact',
      'Bring a date to make a point',
    ], 'Your regulars are yours to keep.'),
  ]),
  QuizSet('m_talk', 'Conversation', -1, [
    QuizQ('Which matters more in conversation?', 'The follow-up question about their answer', [
      'The first question',
      'Having a list of topics ready',
      'Talking about yourself first',
    ], 'The second question is where real conversation starts.'),
    QuizQ('Why does small talk often feel like an interview?', 'Each question starts a new topic instead of following the thread', [
      'Because people are boring',
      'Because you asked too many follow-ups',
      'Because silence is always bad',
    ], 'Follow the thread instead of hopping topics.'),
    QuizQ('What does visible listening look like?', 'Summarizing what you heard and asking one more question', [
      'Topping their story with a better one',
      'Jumping straight to advice',
      'Filling every pause',
    ], 'People remember how heard they felt.'),
    QuizQ('Not sure if they want advice?', 'Ask: “Do you want ideas, or just to vent?”', [
      'Always give advice',
      'Never give advice',
      'Change the subject',
    ], 'Asking saves you both from a mismatch.'),
    QuizQ('What makes a good short story?', 'Setup, tension, payoff, and cutting details that don’t serve the ending', [
      'Every detail, in order',
      'No ending, so people wonder',
      'Making it longer for suspense',
    ], 'Short and with a clear ending.'),
    QuizQ('What should you do with an open loop you start?', 'Close it next time; always pay it off', [
      'Leave it open to keep them hooked',
      'Pretend you never said it',
      'Open three more',
    ], 'An open loop you never close feels like a tactic.'),
    QuizQ('What is safe to tease about?', 'Small choices and situations, like a bad coffee order', [
      'Looks or weight',
      'Their insecurities',
      'Their family',
    ], 'Keep teasing small, chosen and kind.'),
    QuizQ('A tease lands badly and they go quiet. What now?', 'Apologize lightly and move on', [
      'Double down so you don’t look weak',
      'Explain why it was funny',
      'Leave the conversation',
    ], 'Watch the reaction and adjust.'),
  ]),
  QuizSet('m_friends', 'Friendship and belonging', -1, [
    QuizQ('Roughly how much time does it take to become casual friends?', 'Around 50 hours together', [
      'One great conversation',
      'About 2 hours',
      'Exactly one year, no matter what',
    ], 'Research puts casual friendship around 50 hours, close friendship around 200.'),
    QuizQ('Why do adults lose friends?', 'The built-in shared time disappears', [
      'Adults don’t need friends',
      'Because of big fights, mostly',
      'Friendships always end after college',
    ], 'Neglect, not conflict, is the usual cause.'),
    QuizQ('How do acquaintances usually become friends?', 'Someone makes a small invite outside the usual setting', [
      'They just happen on their own',
      'By sharing your deepest secrets on day one',
      'By waiting for the other person to ask',
    ], 'Be the one who asks first.'),
    QuizQ('How does closeness grow?', 'In small, reciprocal steps of sharing', [
      'One big confession',
      'Never sharing anything personal',
      'Sharing everything at once',
    ], 'Share a little more each time, and match what they share.'),
    QuizQ('What keeps friendships alive over years?', 'Recurring rituals and small check-ins', [
      'Only meeting when there’s a crisis',
      'Waiting for them to reach out',
      'One big trip every decade',
    ], 'Rituals remove the planning work.'),
    QuizQ('When does showing up build the most loyalty?', 'During moves, losses and celebrations', [
      'Only on ordinary weekends',
      'Never; loyalty is automatic',
      'Only when it’s convenient',
    ], 'Big moments matter most.'),
    QuizQ('How should you introduce two people?', 'With a hook about something they share, then step back', [
      'Just say their names and walk away',
      'Tell each of them the other’s secrets',
      'Do all the talking for them',
    ], 'A shared hook gives them a reason to talk.'),
    QuizQ('Why be the connector?', 'Connectors get invited more and meet more people', [
      'It’s a lot of work for nothing',
      'Only so people owe you favors',
      'It makes you look busy',
    ], 'Bringing people together puts you at the center.'),
  ]),
  QuizSet('m_mind', 'Confidence and mindset', -1, [
    QuizQ('How do social nerves shrink?', 'With small, repeated practice steps', [
      'By avoiding scary situations',
      'By waiting until you feel ready',
      'With one huge leap',
    ], 'Avoidance makes fear bigger later.'),
    QuizQ('When do you move up a rung on your comfort ladder?', 'When the current rung feels boring', [
      'After one try, no matter what',
      'Never; stay comfortable',
      'Skip straight to the top',
    ], 'Boring means your nervous system learned it’s safe.'),
    QuizQ('What’s the goal with nerves?', 'To act anyway, not to feel nothing', [
      'To feel no nerves at all first',
      'To hide them completely',
      'To quit when they show up',
    ], 'Some nerves every time is normal.'),
    QuizQ('A no is usually about…', 'Fit, timing or their situation', [
      'Your worth as a person',
      'Proof you should stop asking anyone',
      'A sign to argue your case',
    ], 'Rejection is information about fit.'),
    QuizQ('What should you track to stay motivated?', 'Asks made', [
      'Only yeses',
      'Rejections, to prove a point',
      'Nothing',
    ], 'The yeses follow the asks.'),
    QuizQ('How does a good coach talk about a mistake?', 'Honest about what happened, clear about the next step', [
      '“That was perfect”',
      '“You’re hopeless”',
      'They ignore it',
    ], 'Neither lying nor crushing.'),
    QuizQ('Who should you compare yourself to?', 'Yourself 12 weeks ago', [
      'People’s highlight reels online',
      'Your most successful friend',
      'Celebrities',
    ], 'Use your scorecard, not social media.'),
    QuizQ('Certain accounts always make you feel worse. What do you do?', 'Mute them', [
      'Check them more often',
      'Comment on them',
      'Copy their life exactly',
    ], 'You’re allowed to curate your inputs.'),
  ]),
  QuizSet('m_bounds', 'Boundaries and conflict', -1, [
    QuizQ('What makes a good no?', 'Warm, brief and final, with no long excuse', [
      'A long detailed explanation',
      'Saying yes and not showing up',
      'Ignoring the invite',
    ], 'Long excuses invite negotiation.'),
    QuizQ('Someone pushes you to drink. A complete answer is…', '“I’m good with a soda.”', [
      'Giving in so you fit in',
      'A long explanation of your history',
      'Leaving without a word',
    ], 'Short and calm is enough.'),
    QuizQ('Which is the right shape for raising an issue?', '“When X happened, I felt Y. Could we Z?”', [
      '“You always do this”',
      '“Everyone thinks you’re selfish”',
      'Saying nothing until you explode',
    ], 'One specific event, your feelings, a clear request.'),
    QuizQ('When should you raise a hard topic?', 'At a calm time, ideally in person', [
      'In the heat of the moment',
      'In a long text at 2 am',
      'In front of a group',
    ], 'Calm and private works best.'),
    QuizQ('Which is a real apology?', 'Naming what you did, its effect, and what you’ll change', [
      '“Sorry you feel that way”',
      '“Sorry, but you started it”',
      '“Whatever, sorry”',
    ], 'No excuses attached.'),
    QuizQ('What makes relationships strong?', 'Repairing well after conflict', [
      'Never having any conflict',
      'Always winning arguments',
      'Avoiding hard topics forever',
    ], 'Repair is a two-person skill.'),
    QuizQ('Someone criticizes you. What’s the first move?', 'Get curious and ask for an example', [
      'Defend yourself immediately',
      'Criticize them back',
      'Agree with everything to end it',
    ], 'Curiosity before defensiveness.'),
    QuizQ('Is “Thanks, let me think about that” a good response to criticism?', 'Yes; you can sort what’s true later', [
      'No; you must agree on the spot',
      'No; it sounds weak',
      'Only if they’re your boss',
    ], 'Keep the useful part, leave the rest.'),
  ]),
  QuizSet('m_direction', 'Discipline and direction', -1, [
    QuizQ('What beats motivation?', 'Systems and an environment that makes good habits easy', [
      'More willpower',
      'Waiting until you feel like it',
      'Big New Year’s resolutions',
    ], 'Disciplined people usually just have better setups.'),
    QuizQ('Which is an example of making a bad habit harder?', 'Charging your phone in another room', [
      'Keeping junk food on the counter',
      'Staying logged into every app',
      'Putting the TV remote in your hand',
    ], 'Add friction to what you want less of.'),
    QuizQ('What is habit stacking?', 'Attaching a new habit to one you already do', [
      'Doing ten new habits at once',
      'Stacking up excuses',
      'Only doing habits on weekends',
    ], 'After coffee, 10 minutes of reading.'),
    QuizQ('Someone asks why you aren’t drinking. Best answer?', 'A short, calm line like “I feel better without it”', [
      'A long story about your past',
      'Have one drink to avoid the question',
      'Leave immediately',
    ], 'Short and calm ends most questions.'),
    QuizQ('Which plans suit a sober social life best?', 'Activity-based plans like hikes, games, sports and cooking', [
      'Long nights sitting at bars',
      'Staying home every weekend',
      'Only events with an open bar',
    ], 'Doing something together beats bar-sitting.'),
    QuizQ('What is money for in this course?', 'Calm and stability, not showing off', [
      'Impressing people on the first date',
      'Buying status symbols',
      'Nothing; money doesn’t matter at all',
    ], 'Stability reads as attractive because it’s calm.'),
    QuizQ('Which is one of the money basics?', 'An emergency cushion and avoiding high-interest debt', [
      'Spending everything each month',
      'Using credit to look successful',
      'Never knowing where your money goes',
    ], 'Dull and powerful.'),
    QuizQ('How often should you check your calendar against your values?', 'Once a week, adjusting next week', [
      'Never',
      'Once every five years',
      'Only when something goes wrong',
    ], 'Small weekly adjustments beat big overhauls.'),
  ]),
  QuizSet("r_routine", "Daily discipline", -1, [
    QuizQ("What should your first hit of the day come from?", "Something you do, not a screen", ["Checking messages right away", "The news, so you are informed", "Social media, to wake up"], "Keep the phone away for the first 30 to 60 minutes."),
    QuizQ("When should you choose your one early task?", "The night before", ["As you wake up", "After checking email", "Whenever you feel motivated"], "Nothing to decide in the morning means less to resist."),
    QuizQ("What does a deep work block need?", "Phone out of reach, one task, a timer", ["Music videos in the background", "Notifications on, in case", "Several tasks at once to save time"], "Switching tasks drains energy and gets little done."),
    QuizQ("When do daily rewards work best?", "After the task they are tied to", ["Before the work, to get in the mood", "Only on weekends", "Never, rewards are weakness"], "Your brain learns that effort leads to reward."),
    QuizQ("You missed your routine yesterday. What is the rule?", "Never miss two days in a row", ["Start again next Monday", "The streak is gone, so take the week off", "Double the routine today as punishment"], "Missing once is normal; missing twice starts a new pattern."),
    QuizQ("What is the night audit?", "What I finished, my hardest moment, what I will do tomorrow", ["A list of everything that went wrong", "A long diary entry", "Checking social media one last time"], "End the day on what you did."),
    QuizQ("How should tomorrow’s tasks be written?", "Specific, with the one that matters circled", ["As vaguely as possible", "As many as you can fit", "Only in your head"], "\"Send the draft to Mike\" beats \"work on project\"."),
    QuizQ("What is a \"bad day\" version of your routine for?", "So you never have a zero day", ["An excuse to skip the routine", "Only for when you are on holiday", "Replacing the routine permanently"], "A smaller version keeps the chain going."),
  ]),
  QuizSet("r_reset", "Hard resets", -1, [
    QuizQ("What should a reset start with?", "An honest audit of where you are", ["Ten new habits at once", "Buying new gear", "Waiting for January"], "You cannot fix what you will not look at."),
    QuizQ("Why subtract before you add?", "New habits need space and energy", ["Adding is always better", "Subtracting is just laziness", "It makes no difference"], "Cut what drains you first."),
    QuizQ("What is an open loop in this module?", "A small unfinished thing taking up mental space", ["A finished task", "A long-term goal", "A type of workout"], "Close it or drop it, and your head clears."),
    QuizQ("What beats willpower for good habits?", "An environment where the right choice is easy", ["Trying harder every day", "Feeling guilty", "Watching motivational videos"], "Gym bag by the door, phone in another room."),
    QuizQ("In the Sunday plan, what is a task without a time slot?", "Just a wish", ["The most important task", "A finished task", "A boundary"], "Give your big three a time."),
    QuizQ("How long does a useful reset take?", "One focused weekend can be enough to start", ["At least a year", "Exactly 90 days", "It has to start on January 1st"], "Then repeat a short version weekly."),
    QuizQ("Avoiding tasks, exhaustion and harsh self-talk can mean what?", "You may be running on empty", ["You are simply lazy", "You need to push twice as hard", "Nothing at all"], "Slow down and rebuild in small steps."),
    QuizQ("If a heavy, flat feeling lasts for weeks, what helps?", "Talking to a doctor or counselor", ["Ignoring it until it passes", "Working longer hours", "Cutting off all friends"], "Asking for help is a strength."),
  ]),
  QuizSet("r_rewire", "Habits and identity", -1, [
    QuizQ("What is the first step to changing a pattern?", "Noticing it and its trigger", ["Feeling ashamed of it", "Pretending it is not there", "Waiting for it to go away"], "Notice, interrupt, replace, repeat."),
    QuizQ("You slip back into an old pattern. What does it mean?", "It is normal; it is another chance to repeat the new one", ["You have failed for good", "The method does not work", "You should give up on changing"], "Old patterns sneak back; keep repeating."),
    QuizQ("How is a new identity built?", "By small actions that become evidence", ["By waiting to feel different first", "By telling everyone your plans", "By one big dramatic change"], "Kept promises are proof you can trust yourself."),
    QuizQ("What is a proof list for?", "Looking at real wins when doubt shows up", ["Showing off to others", "Listing your mistakes", "Tracking other people’s progress"], "Evidence beats feelings."),
    QuizQ("What helps with an old story like \"nothing works for me\"?", "Checking it against facts and changing the language", ["Repeating it until it feels true", "Ignoring all evidence", "Agreeing with it to stay safe"], "Talk to yourself like a good coach."),
    QuizQ("What counts as an input?", "Feeds, shows, conversations and the people around you", ["Only books", "Only food", "Nothing you see by accident"], "Unfollow what drains you."),
    QuizQ("Who should you compare yourself to?", "Who you were last month", ["Friends with the best news", "People on social media", "Everyone your age"], "There is no race."),
    QuizQ("Which is a warning sign of a quick-fix promise?", "A guarantee of fast results and pressure to buy now", ["Advice to sleep more", "A suggestion to take a walk", "An honest \"results vary\""], "Real change is slower and less exciting."),
  ]),
  QuizSet("r_direction", "Finding direction", -1, [
    QuizQ("If you do not know what you want, what helps most?", "Small experiments based on a curiosity list", ["Thinking harder until it is clear", "Waiting for a sign", "Copying a friend’s plan"], "Clarity comes from action."),
    QuizQ("After a tiny experiment, what should you ask?", "Did it give me energy, and do I want more?", ["How much did it cost?", "Did anyone notice?", "Was it perfect?"], "Then continue or pivot."),
    QuizQ("Why sketch three possible lives?", "It shows options and makes choices feel less final", ["To pick the most impressive one", "To prove your current path is wrong", "To avoid making any decision"], "Look for threads that appear in more than one."),
    QuizQ("What is an anti-vision?", "Your life in five years if nothing changes", ["Your dream life", "A list of goals", "Someone else’s life"], "It pushes you away from where you are drifting."),
    QuizQ("Which is an if-then plan?", "\"If I get home too tired, I will do 15 minutes at home.\"", ["\"I will try harder.\"", "\"I hope it goes well.\"", "\"I will start when I feel ready.\""], "Plan for the obstacle in advance."),
    QuizQ("How many big goals should you chase at once?", "One main goal per season", ["As many as possible", "Exactly five", "None, goals are pointless"], "Pick the one that makes others easier."),
    QuizQ("Which parts of life are \"glass balls\"?", "Health and close relationships", ["Social media followers", "Your favorite shows", "Every small chore"], "Keep the glass ones steady."),
    QuizQ("What turns a goal into results?", "A system or rule you follow daily", ["Writing it on a vision board only", "Thinking about it often", "Telling people about it"], "A rule is a decision you make once."),
  ]),
  QuizSet("r_tools", "Thinking tools", -1, [
    QuizQ("Why write a problem down?", "It turns vague worry into steps you can take", ["It makes the problem bigger", "So you can forget about it forever", "It is only for school"], "A problem written clearly is half solved."),
    QuizQ("Where do most of your results usually come from?", "A small share of your actions", ["Every task equally", "Only luck", "The tasks you enjoy least"], "Find the few that matter."),
    QuizQ("What helps more than constant worry?", "Planning for the likeliest problems once", ["Worrying about everything", "Ignoring all risks", "Asking others to worry for you"], "Control your response, not every outcome."),
    QuizQ("When does knowledge change your life?", "When you apply it", ["When you save it", "When you read twice as much", "Never"], "Try one thing within 48 hours."),
    QuizQ("What does owning the outcome mean?", "Finding the best way to get the result yourself", ["Following instructions and stopping there", "Waiting for someone else to fix it", "Finding someone to blame"], "Ask \"what can I do?\""),
    QuizQ("A decision can wait a week with no harm. What should you do?", "Take time to gather information and think", ["Decide instantly to get it over with", "Let someone pressure you", "Never decide"], "Rushing creates mistakes."),
    QuizQ("What helps when you face too many options?", "Narrow to a few that fit your goals", ["Compare every possible option", "Ask everyone you know", "Keep searching forever"], "Set a limit and a \"good enough\" bar."),
    QuizQ("Your morning went badly. What does the four-quarters idea say?", "Win the next quarter", ["The day is ruined, start tomorrow", "Skip the rest of the day", "Start again next week"], "Each quarter is a fresh start."),
  ]),
  QuizSet("r_presence", "Presence and small things", -1, [
    QuizQ("Which habit reads as calm and confident?", "Speaking a little slower", ["Talking as fast as possible", "Avoiding eye contact", "Rushing everywhere"], "Slow, steady and warm."),
    QuizQ("What is the best wardrobe advice here?", "Clean, simple clothes that fit", ["Flashy brands to impress strangers", "Whatever is closest", "Only gym clothes"], "Small habits matter more than looks."),
    QuizQ("What is \"positive gossip\"?", "Praising people when they are not around", ["Spreading rumors", "Talking about yourself", "Complaining about coworkers"], "It builds trust when it gets back to them."),
    QuizQ("You are late. What lands better?", "\"Thank you for waiting.\"", ["A long list of excuses", "Saying nothing", "Blaming traffic and the other person"], "Gratitude beats another apology."),
    QuizQ("Feeling scattered around someone you like is…", "Normal, so plan the easy parts ahead", ["A sign you should give up", "Proof she is not interested", "Something to hide by talking nonstop"], "Then focus outward on her."),
    QuizQ("Which is a thoughtful gesture?", "Offering two dinner ideas and letting her choose", ["Deciding everything without asking", "Making her plan everything", "Picking the loudest place"], "Planning plus room for her choice."),
    QuizQ("How should you say no?", "Briefly, without a long explanation", ["With five reasons", "By apologizing many times", "By saying yes and not showing up"], "Every extra reason is something to argue with."),
    QuizQ("What is part of a yearly life check?", "Making sure you can get back into your accounts", ["Counting your followers", "Buying the newest phone", "Ranking your friends"], "Account access, support, admin and essentials."),
  ]),
  QuizSet("rp_self", "Your side of it", -1, [
    QuizQ("Why start relationship repair with yourself?", "You can only change how you show up, and that changes the dynamic", ["Because it is always your fault", "So the other person has to change first", "It does not matter who starts"], "Owning your part is not taking all the blame."),
    QuizQ("What is a trigger?", "A moment that hits harder than the situation deserves", ["Any disagreement", "A sign the relationship is over", "A rule your partner broke"], "Knowing yours lets you pause instead of react."),
    QuizQ("One partner chases, the other pulls away. What happens if nothing changes?", "The more one chases, the more the other withdraws", ["They naturally balance out", "The chaser always wins", "Nothing, it is healthy"], "Name the pattern and agree on what helps."),
    QuizQ("Why calm your body before a hard talk?", "In fight-or-flight you focus on winning, not understanding", ["So you can win the argument", "To avoid the topic forever", "It makes no difference"], "Calming down is getting ready, not avoiding."),
    QuizQ("Which is a need, not a complaint?", "\"I feel more connected when I hear from you during the day.\"", ["\"You never text me back.\"", "\"You only think about yourself.\"", "\"Why are you always on your phone?\""], "Needs invite solutions; complaints invite defense."),
    QuizQ("What is a good first step after you overreact?", "Look at what happened, what you felt and what it meant to you", ["Pretend it never happened", "Blame the other person", "Promise never to feel that again"], "Patterns show up over a few weeks."),
    QuizQ("What does owning your part mean?", "Asking honestly what you do that makes things harder", ["Taking all the blame", "Apologizing for everything", "Agreeing with everything they say"], "Someone has to go first."),
    QuizQ("Which helps a partner understand your trigger?", "Telling them calmly what sets you off and why", ["Expecting them to guess", "Testing them to see if they notice", "Getting angry so they learn"], "Understanding replaces guessing."),
  ]),
  QuizSet("rp_talk", "Talking so you are heard", -1, [
    QuizQ("What usually decides how a hard conversation ends?", "How it starts", ["Who talks longest", "Who is more right", "How loud it gets"], "Start soft."),
    QuizQ("Which is a soft start?", "\"Can I bring up something that has been on my mind?\"", ["\"We need to talk about your attitude.\"", "\"You always do this.\"", "\"I am done with this.\""], "Calm, no blame, something kind."),
    QuizQ("What is the feeling, need, request shape?", "\"When this happened, I felt…, I need…, would you be willing to…?\"", ["\"You did this, so you owe me…\"", "\"Everyone agrees that you…\"", "\"If you loved me, you would…\""], "Keep the request small and specific."),
    QuizQ("When is a poor time for a hard talk?", "When either of you is tired, hungry or rushed", ["On a calm weekend morning", "After asking \"is now good?\"", "During a planned check-in"], "Ask first, or agree on a time."),
    QuizQ("Why stick to one topic?", "Adding old issues makes it a fight about everything", ["So you can bring up the rest later as ammunition", "It is the rule in court", "It makes the talk longer"], "Note other issues for another day."),
    QuizQ("What is wrong with \"always\" and \"never\"?", "They are rarely true and start an argument about the word", ["Nothing, they add emphasis", "They are too polite", "They are only fine in texts"], "Stick to the specific event."),
    QuizQ("Which is a complaint, not criticism?", "\"The dishes were left again and I felt it was all on me.\"", ["\"You are so lazy.\"", "\"You are selfish.\"", "\"What is wrong with you?\""], "Complaints are about actions, not character."),
    QuizQ("For long-distance couples, where should a hard talk happen?", "On a planned call with privacy and time", ["Over a rushed text", "In a group chat", "Not at all"], "Texts are easy to misread."),
  ]),
  QuizSet("rp_listen", "Listening so they feel heard", -1, [
    QuizQ("What should you do before giving your side?", "Reflect back what you heard", ["Correct their facts", "List your own complaints", "Change the subject"], "People escalate when they do not feel heard."),
    QuizQ("What does validating mean?", "Saying their feelings make sense, even if you see it differently", ["Agreeing they are right", "Giving in", "Pretending you feel the same"], "Understanding first, then your view."),
    QuizQ("Someone vents about their day. What is a good first move?", "Ask if they want ideas or just want you to listen", ["Give a list of solutions right away", "Tell them it is not a big deal", "Share a worse story of your own"], "Fixing too fast can feel dismissive."),
    QuizQ("Which is a curious question?", "\"What was that like for you?\"", ["\"Why would you do that?\"", "\"Are you serious?\"", "\"What is your problem?\""], "Avoid questions that are accusations."),
    QuizQ("What is a bid for connection?", "A small attempt to get attention, like a comment or a shared joke", ["A formal request for a date", "An argument", "A gift"], "Turn toward small bids."),
    QuizQ("Why do small bids matter?", "Responding to them builds closeness over time", ["They do not, only big gestures count", "They are a sign of neediness", "They should be ignored to avoid spoiling someone"], "Seconds each, adding up over months."),
    QuizQ("After reflecting back, when do you share your view?", "Once they say you understood them", ["Immediately, in the same sentence", "Never", "Only if they ask in writing"], "Then they are more open to hearing you."),
    QuizQ("Which response validates?", "\"I can see why that would feel hurtful.\"", ["\"You are overreacting.\"", "\"That is not what happened.\"", "\"Calm down.\""], "Validation calms things down."),
  ]),
  QuizSet("rp_conflict", "Fighting fair", -1, [
    QuizQ("You are flooded mid-argument. What should you do?", "Call a break, name when you will come back, and return", ["Keep going until someone wins", "Walk out without saying anything", "Raise your voice to be heard"], "At least 20 minutes usually helps."),
    QuizQ("What should you do during a break?", "Something calming, not rehearsing your arguments", ["Plan your comeback", "Text friends about who is right", "Scroll their social media"], "Let your body settle."),
    QuizQ("Which habit is the most harmful of the four?", "Contempt: mocking, eye-rolling, sarcasm", ["Taking a break", "Asking for a do-over", "Making a complaint"], "Replace it with appreciation and respect."),
    QuizQ("What is the alternative to defensiveness?", "Taking responsibility for your part, even a small one", ["Counter-attacking", "Making excuses", "Changing the subject"], "It lowers the temperature fast."),
    QuizQ("Which is a repair attempt?", "\"Okay, that came out wrong. Can I try again?\"", ["\"Whatever.\"", "\"You always ruin everything.\"", "Going silent for the night"], "Make them, and accept them."),
    QuizQ("Why does the same argument keep coming back?", "It is usually about a deeper need, not the surface issue", ["One person is simply wrong", "Arguments repeat for no reason", "You have not argued loudly enough"], "Talk about what it means to each of you."),
    QuizQ("What is a lasting problem?", "A difference in personality or values that may never fully change", ["A problem that proves the relationship is wrong", "Something solved in one talk", "Any argument about chores"], "Handle it with humor, kindness and small compromises."),
    QuizQ("Your partner makes a clumsy repair attempt. What should you do?", "Accept it", ["Point out it was clumsy", "Ignore it to make a point", "Demand a better one"], "Accepted repairs are what keep couples close."),
  ]),
  QuizSet("rp_trust", "Rebuilding trust", -1, [
    QuizQ("How does trust usually break?", "In big breaches and in many small broken promises", ["Only through cheating", "Only through lying", "It never really breaks"], "Small breaks add up quietly."),
    QuizQ("Which is a real apology?", "\"I lied. I see it hurt you. That was my fault. From now on I will tell you the truth.\"", ["\"I am sorry you feel that way.\"", "\"I am sorry, but you made me.\"", "\"Can we just move on?\""], "Name it, own it, say what changes."),
    QuizQ("After apologizing, what should you avoid?", "Demanding forgiveness on your timeline", ["Listening to their response", "Keeping your promises", "Answering their questions"], "Forgiveness is their choice."),
    QuizQ("What finishes rebuilding trust?", "Consistent behavior over time", ["One big gesture", "A perfect apology", "Telling them to trust you"], "Words start it; behavior finishes it."),
    QuizQ("As the hurt partner, what are you allowed to do?", "Ask questions, take time and say what you need", ["Nothing, you must forgive quickly", "Only accept the first apology", "Never bring it up again"], "Healing is not a straight line."),
    QuizQ("How should the hurt partner judge change?", "Whether actions match words over weeks, not days", ["By how sorry they sound", "By one good day", "By the gifts they give"], "Patterns tell you more than promises."),
    QuizQ("When is a couples counselor worth it?", "When the same hurt repeats or you cannot talk without fighting", ["Only once it is over", "Never, it means failure", "Only for married couples"], "A skill coach for the relationship."),
    QuizQ("Threats, control or physical harm are…", "Safety issues, not communication problems", ["Normal in heated fights", "Fixed by better scripts", "Signs of deep love"], "Reach out for help and make a safety plan."),
  ]),
  QuizSet("rp_reconnect", "Reconnecting", -1, [
    QuizQ("Why does closeness usually fade?", "Many ordinary days of passing like roommates", ["One big fight", "Spending time together", "Talking too much"], "Small daily rituals fix it."),
    QuizQ("Which is a good daily ritual?", "A phone-free hello with one real question", ["Checking their phone", "A quick wave while scrolling", "Only talking about chores"], "Make greetings count."),
    QuizQ("What makes appreciation land?", "Being specific about what they did", ["Saying \"thanks for everything\" once a year", "Mentioning it only in fights", "Comparing them to others"], "Specific beats general."),
    QuizQ("Healthy couples share…", "Many more positive moments than negative ones", ["Exactly as many good as bad moments", "Mostly complaints, to stay honest", "No feelings at all"], "Aim for several positives per negative."),
    QuizQ("What goes in a weekly check-in?", "What went well, any hurts, what each needs, something to look forward to", ["A list of their mistakes", "Only money talk", "Who won the week"], "Start and end with appreciation."),
    QuizQ("Why try new things together?", "Novelty brings back excitement and new shared stories", ["To prove who is more adventurous", "Because routine is bad", "To avoid talking"], "It does not need to be expensive."),
    QuizQ("What helps long-distance couples most?", "Scheduled calls, shared activities and a next-visit date", ["Texting constantly all day", "Avoiding hard topics", "Checking their location"], "Structure keeps you close."),
    QuizQ("Loneliness or jealousy in long distance should be…", "Talked about openly before it turns into fights", ["Hidden to avoid drama", "Used as a test", "Ignored until the next visit"], "Texts are easy to misread."),
  ]),
  QuizSet("sp_voice", "Clear speech", -1, [
    QuizQ("What is the most common cause of unclear speech?", "Speaking too fast", ["Having an accent", "A deep voice", "Using short words"], "Slow down about 20 percent."),
    QuizQ("What should replace \"um\" and \"like\" when you need a moment?", "A short pause", ["A longer \"ummm\"", "Repeating your last word", "Laughing"], "Silence sounds thoughtful."),
    QuizQ("How long does a useful pause feel to the listener?", "Normal, even though it feels long to you", ["Awkward and rude", "Like you forgot what to say", "Too short to notice"], "One to two seconds is fine."),
    QuizQ("Mumbling usually comes from…", "A lazy jaw and swallowed word endings", ["Speaking too slowly", "Breathing too deeply", "Using big words"], "Open your mouth and land the consonants."),
    QuizQ("Where should you breathe from when speaking?", "Your belly, so your stomach moves", ["Your chest and shoulders", "Only through your mouth in gasps", "It does not matter"], "Low breath gives a steadier voice."),
    QuizQ("When should you take a breath?", "Before a sentence, not halfway through it", ["Only when you run out of air", "Never during a talk", "After every word"], "Let the voice ride the out-breath."),
    QuizQ("How should a statement end?", "With the voice dropping", ["With the voice rising like a question", "Louder than it started", "With \"you know?\""], "Rising endings sound unsure."),
    QuizQ("What keeps a voice from sounding monotone?", "Varying pitch and stressing the key word", ["Speaking at one steady pitch", "Speaking faster", "Using more fillers"], "Stress the one word that matters most."),
  ]),
  QuizSet("sp_think", "Clear thinking", -1, [
    QuizQ("What should you know before you speak?", "Your main point in one sentence", ["Every detail in order", "A long list of facts", "A joke to open with"], "Rambling is usually a thinking problem."),
    QuizQ("What is the PREP structure?", "Point, reason, example, point", ["Pause, repeat, explain, pause", "Prepare, rehearse, edit, perform", "Problem, risk, effect, plan"], "It gives the conclusion first, then the support."),
    QuizQ("Where should the bottom line go?", "At the start", ["At the very end", "Hidden in the middle", "Left out so they ask"], "People listen better once they know where you are going."),
    QuizQ("Why group points in threes?", "Easy to follow and remember", ["It sounds longer", "Three is a lucky number", "So you can skip the best one"], "Listeners cannot scroll back."),
    QuizQ("You have seven points to make. What does it usually mean?", "You have not decided which matter most", ["You are well prepared", "You should talk faster", "You need eight"], "Pick the strongest three."),
    QuizQ("What makes an explanation click fastest?", "A concrete example or comparison", ["More jargon", "Longer sentences", "Reading from notes"], "Plain words, one idea at a time."),
    QuizQ("Better than asking \"does that make sense?\"", "Ask them to say it back in their words", ["Ask nothing and move on", "Repeat it louder", "Ask if they are paying attention"], "It checks real understanding."),
    QuizQ("Which update leads with the bottom line?", "\"I will be 20 minutes late; the train broke down.\"", ["\"So this morning I got up, and then…\"", "\"You will not believe what happened.\"", "\"Well, there were a few things…\""], "Conclusion first, then detail."),
  ]),
  QuizSet("sp_pressure", "Speaking under pressure", -1, [
    QuizQ("Someone asks you a tough question. What first?", "Pause and breathe before answering", ["Answer instantly to look sharp", "Change the subject", "Ask them why they asked"], "A pause reads as confident."),
    QuizQ("Which is an honest way to buy time?", "\"Good question, let me think for a second.\"", ["Talking until an answer comes", "Pretending not to hear", "Answering a different question"], "Then lead with your point."),
    QuizQ("What is the \"what, so what, now what\" structure for?", "Organizing answers on the spot", ["Memorizing speeches", "Ending conversations", "Writing emails only"], "Situation, why it matters, next step."),
    QuizQ("A racing heart before speaking can be called…", "Excitement", ["A sign you will fail", "Proof you are unprepared", "A reason to cancel"], "The body response is similar."),
    QuizQ("What should you prepare word for word?", "Your opening sentence", ["The entire talk", "Nothing at all", "Only your jokes"], "The first 30 seconds are hardest."),
    QuizQ("How do you get into a busy group conversation?", "Jump in at a natural pause with a short, connected point", ["Wait for a perfect silence", "Talk louder over everyone", "Give a long speech"], "Short contributions get heard."),
    QuizQ("You do not know the answer. What sounds most credible?", "\"I don’t know, but I’ll find out.\"", ["Making something up", "Changing the topic", "Answering with jargon"], "Bluffing costs trust."),
    QuizQ("You lose your place mid-sentence. What helps?", "Pause, summarize your last point, and carry on", ["Apologize repeatedly", "Start over from the beginning", "Stop talking completely"], "The audience rarely notices if you stay calm."),
  ]),
  QuizSet("sp_words", "Precise words", -1, [
    QuizQ("What is the goal of word choice?", "The exact word, not the biggest one", ["The longest word you know", "Words nobody else uses", "As many words as possible"], "Precision over impressing."),
    QuizQ("Which is the strongest phrasing?", "\"We decided.\"", ["\"We made a decision.\"", "\"A decision was made by us.\"", "\"We sort of came to a decision.\""], "Let verbs do the work."),
    QuizQ("Which word is a hedge?", "\"Kind of\"", ["\"Decided\"", "\"Because\"", "\"Specifically\""], "Use hedges on purpose, not by habit."),
    QuizQ("When are hedges useful?", "When you are genuinely unsure, or being gentle", ["Always, to sound polite", "Never", "Only in writing"], "As a habit they make you sound unsure."),
    QuizQ("What makes new words stick?", "Writing your own sentence and using the word", ["Reading a list once", "Memorizing spellings", "Avoiding using it until perfect"], "Use it three times that week."),
    QuizQ("What is the biggest vocabulary builder?", "Reading widely", ["Word-a-day lists alone", "Watching short videos", "Using a thesaurus on every sentence"], "Context makes words stick."),
    QuizQ("Which is more specific?", "\"It took 50 minutes to go four miles.\"", ["\"Traffic was really bad.\"", "\"There was a lot of traffic.\"", "\"Traffic was the worst.\""], "Numbers and details make people see it."),
    QuizQ("Which verb is more precise than \"said\"?", "\"Admitted\"", ["\"Talked\"", "\"Went\"", "\"Did\""], "Specific verbs carry meaning."),
  ]),
  QuizSet("m_doubts", "Doubts that hold you back", -1, [
    QuizQ("What lasts longer than memorized lines?", "Who you are: your habits, standards and self-image", ["Better scripts", "Funnier openers", "Texting templates"], "Scripts are training wheels."),
    QuizQ("Why are fixed traits like height a tempting excuse?", "You cannot change them, so they let you off the hook", ["They are the only thing that matters", "They prove dating is unfair", "They are easy to fix"], "Focus on what you can control."),
    QuizQ("What helps most when you are busy?", "Attaching social time to things you already do", ["Waiting for a free month", "Quitting your job", "Going out every night for a week"], "One weekly regular adds up."),
    QuizQ("Why do many attempts fail?", "They were short, inconsistent or built on tricks", ["Because some people are unlucky", "Because effort never works", "Because the right line was missing"], "Real change takes months."),
    QuizQ("What should you track early on?", "Effort, not outcomes", ["Only dates", "Only matches", "Nothing until results come"], "Progress shows in effort first."),
    QuizQ("If someone cares only about money, they are…", "Not the person you want", ["Everyone", "A reason to give up", "Proof you need to spend more"], "Character attracts the right people."),
    QuizQ("What makes someone interesting fast?", "Curiosity and something they care about", ["A dramatic life story", "Expensive hobbies", "Talking mostly about themselves"], "Interesting people are interested people."),
    QuizQ("Your life feels flat. What does it tell you?", "Add one new thing to learn or build", ["You are boring for good", "Hide it in conversation", "Pretend to be busy"], "It is useful information, not a verdict."),
  ]),
  QuizSet("rp_connect", "Conflict to connection", -1, [
    QuizQ("In the chase-and-retreat cycle, what does the pursuer usually fear?", "Being ignored or not mattering", ["Being bored", "Winning the argument", "Nothing at all"], "They push for a response."),
    QuizQ("What does the withdrawer usually fear?", "Failing or being attacked", ["Being too close", "Having fun", "Being right"], "They shut down to stop things getting worse."),
    QuizQ("What helps break the cycle?", "Naming it together as a shared problem", ["Pushing harder until they respond", "Leaving without a word", "Proving who started it"], "The cycle is the enemy, not your partner."),
    QuizQ("Under many arguments is the question…", "\"Are you there for me?\"", ["\"Who is smarter?\"", "\"Who pays more?\"", "\"Who is right about the facts?\""], "Answer the bond question first."),
    QuizQ("What should you do before solving a problem?", "Reconnect first", ["List their mistakes", "Bring up past fights", "Decide alone"], "Fixing while far apart becomes a contest."),
    QuizQ("A talk starts with blame. What is the best move?", "Call a restart and begin again more softly", ["Push through and win", "Match their tone", "Walk out without a word"], "A second soft start beats an hour of arguing."),
    QuizQ("Couples who believe arguing should never happen tend to…", "Bottle things up and blow up later", ["Be the happiest couples", "Never feel resentment", "Communicate best"], "Disagreeing well is the goal."),
    QuizQ("You rate a choice 8 and they rate it 3. What usually happens?", "The person who rated it 8 gets their way this time", ["You argue until one gives up", "Flip a coin", "The 3 wins to be fair"], "Take turns on ties, and keep it to small choices."),
  ]),
  QuizSet("rp_steady", "Steady, not pressuring", -1, [
    QuizQ("Someone has pulled back. Why do extra messages often backfire?", "They feel like pressure and confirm the worry", ["They prove you care, so they always help", "They are ignored, so they do nothing", "They make the other person feel guilty in a good way"], "Every extra message asks for something."),
    QuizQ("What should you do if your heart is racing before a talk?", "Settle first and wait at least 20 minutes", ["Say it now before you lose your nerve", "Send a long text instead", "Push through and stay loud"], "A calmer body makes calmer choices."),
    QuizQ("Which breathing pattern helps your body calm down?", "A longer out-breath than in-breath", ["Fast, shallow breaths", "Holding your breath as long as you can", "A longer in-breath than out-breath"], "In for 4, out for 6."),
    QuizQ("What builds a sense of safety with someone most?", "Steady, reliable behavior over weeks", ["One big romantic gesture", "Expensive gifts", "Telling them you have changed"], "Small promises kept every day."),
    QuizQ("What is the best length for owning a mistake?", "One or two clear sentences", ["A long letter explaining everything", "As long as it takes to be understood", "No words, only gifts"], "Then let your actions carry the rest."),
    QuizQ("When does a kind act stop helping?", "When it comes with a hidden bill", ["When it is small", "When it is done quietly", "When nobody notices it"], "Kindness with strings is a transaction."),
    QuizQ("They are not ready to talk yet. What helps?", "Say once you are ready whenever they are, then wait", ["Remind them daily", "Set a deadline", "Ask their friends to push them"], "Let them set the pace."),
    QuizQ("\"I’ve been trying so hard\" is an example of…", "Keeping score of your effort", ["A healthy boundary", "A repair phrase", "Active listening"], "It turns your changes into a bill they owe."),
  ]),
  QuizSet("rp_letgo", "Space, endings and letting go", -1, [
    QuizQ("They asked for space. What does respecting it look like?", "One calm message, then quiet", ["A friendly check-in every day", "Posting things for them to see", "Asking how long it will take"], "Space means they don’t have to manage you."),
    QuizQ("They clearly said it is over. What is respectful?", "Accept it, even if you disagree", ["Keep trying until they change their mind", "Show up where they will be", "Message from a new account"], "Ignoring a clear no is pressure, not romance."),
    QuizQ("Repeated contact after being told to stop can become…", "Harassment", ["Proof of love", "A good strategy", "Normal persistence"], "Respect their choice."),
    QuizQ("They are seeing someone new. What is the best move?", "Step back fully", ["Compete for them", "Keep tabs on the new person", "Tell them the new person is wrong for them"], "Let them live their choice."),
    QuizQ("Your mood depends on whether they reply. What is the real goal?", "Get your mood back, whatever they decide", ["Make them reply faster", "Check your phone more", "Act happy online"], "Build a life you would want either way."),
    QuizQ("A program guarantees to make her want you back. What is true?", "No method can control another person’s feelings", ["It must work if it has testimonials", "The countdown means it’s urgent", "Paying more makes it work better"], "You can change yourself, not switch someone else."),
    QuizQ("What helps most while grieving a relationship?", "Friends, basics like sleep and food, and time", ["Rushing into something new to prove a point", "Checking their profiles to stay close", "Pretending it doesn’t hurt"], "Let it come in waves."),
    QuizQ("When should you talk to a doctor or counselor about sadness?", "If it stops you functioning for weeks", ["Never, it always passes", "Only if friends tell you to", "Only after a year"], "Getting help is a strength."),
  ]),
  QuizSet("m_pace", "Pace and investment", -1, [
    QuizQ("You're writing paragraphs and getting one-word replies. What helps?", "Ease off and let them meet you halfway", ["Write even longer messages", "Send more often to keep it going", "Ask why they reply so little"], "Match effort early; balance shows mutual interest."),
    QuizQ("Which is the most reliable sign of interest?", "A pattern of effort: reaching out, remembering, following through on plans", ["Their feet point toward you", "They touched their hair once", "They laughed at one joke"], "Look for patterns, not single moments."),
    QuizQ("Someone you like starts replying less. What does that usually mean?", "Less interest or a busy life, not a wish to be chased", ["They want you to chase harder", "They are testing you", "You should go silent to make them miss you"], "Pulling away is rarely an invitation to chase."),
    QuizQ("A chat has stalled. What's reasonable?", "One friendly follow-up, then wait", ["A message every day until they answer", "Three questions in a row", "Call them repeatedly"], "More than one follow-up is chasing."),
    QuizQ("You feel ignored and want to go cold to get a reaction. Better move?", "Say the need plainly and calmly", ["Ignore their texts for a few days", "Post something to make them jealous", "Threaten to end it"], "Protest behavior shows the act, not the hurt."),
    QuizQ("What does \"learning someone\" look like?", "Remembering details and adjusting when something hurts them", ["Feeling strong chemistry", "Texting all day", "Agreeing with everything they say"], "Learning is behavior, not a feeling."),
    QuizQ("Someone keeps you guessing and anxious. That is…", "Uncertainty, not chemistry", ["Proof of strong attraction", "A sign they're the one", "How love should feel"], "A good match feels safe and clear."),
    QuizQ("Which of these is a mistake when you like someone?", "Changing your opinions to match theirs", ["Asking about their day", "Making a clear plan", "Keeping your own hobbies"], "Hiding who you are makes you hard to know."),
  ]),
  QuizSet("rp_safe", "Feeling safe together", -1, [
    QuizQ("Your partner shares a feeling you disagree with. What helps?", "Acknowledge the feeling before discussing facts", ["Tell them they're overreacting", "Explain why they're wrong", "Change the subject"], "You can validate without agreeing."),
    QuizQ("You're upset and not ready to talk. Best option?", "Say you're upset and will talk after some time", ["Say you're fine", "Give the silent treatment", "Argue anyway"], "Pretending to be fine leaves them guessing."),
    QuizQ("Agreeing just to keep the peace tends to…", "Feel fake and slowly break trust", ["Build trust over time", "Prevent all conflict", "Make you more attractive"], "Say what you think, kindly."),
    QuizQ("Which is a good ground rule?", "Resolved issues aren't thrown back in later fights", ["Tell friends about every argument", "Only talk when it's comfortable", "Win every disagreement"], "The past is not ammunition."),
    QuizQ("\"After everything I've done, I guess I don't matter\" is which style?", "The sufferer", ["The punisher", "The tantalizer", "Healthy communication"], "It makes you responsible for their misery."),
    QuizQ("Someone pressures you with guilt for an answer now. A good reply?", "\"I'm not deciding right now. I'll think about it.\"", ["Give in to end it", "Guilt-trip them back", "Agree, then quietly not do it"], "Decide on your own timeline."),
    QuizQ("Someone threatens to hurt themselves if you leave. What matters first?", "Take it seriously and get them real help, like emergency services or a crisis line", ["Ignore it as manipulation", "Promise anything they ask", "Handle it alone and tell no one"], "Their safety matters, and help beyond you does too."),
    QuizQ("Which question prevents many arguments?", "\"Do you want advice, or do you want me to listen?\"", ["\"Why are you upset again?\"", "\"Can we not do this now?\"", "\"Is this about me?\""], "Ask before you fix."),
  ]),
  QuizSet("r_life", "Money basics", -1, [
    QuizQ("What does \"pay yourself first\" mean?", "Move money to savings on payday before spending", ["Treat yourself before paying bills", "Save whatever is left at month's end", "Pay off friends first"], "Saving what's left rarely leaves anything."),
    QuizQ("What does getting one paycheck ahead give you?", "A buffer, so surprises become inconveniences", ["Twice the income", "No need to budget", "A higher credit score instantly"], "Live on last month's money."),
    QuizQ("A good first step to spend less?", "Cancel one recurring cost you don't value", ["A strict budget for every category", "Stop all fun spending", "Ignore the problem"], "Small cuts that stick beat big budgets that collapse."),
    QuizQ("Your real monthly number should include…", "Irregular costs like repairs, gifts and annual bills", ["Only rent and food", "Only monthly bills", "Only what you remember"], "Most people guess low."),
    QuizQ("Where should savings go?", "A separate account you don't spend from", ["Your everyday spending account", "Cash under the mattress", "Wherever is easiest to spend"], "Separation protects it."),
    QuizQ("When your income goes up, a smart move is…", "Raise your automatic savings a little", ["Spend all of the raise", "Stop saving", "Take on new debt"], "Grow savings with income."),
    QuizQ("Why move the money from a cancelled subscription into savings?", "So the win is visible and doesn't get spent elsewhere", ["Banks require it", "It earns huge interest", "It doesn't matter"], "Make progress visible."),
    QuizQ("How many months of statements give a good estimate?", "About three", ["One week", "One day", "Ten years"], "Three months smooths out the bumps."),
  ]),
  QuizSet("sp_direct", "Direct, not harsh", -1, [
    QuizQ("A more confident swap for \"Sorry to bother you\"?", "\"Thanks for your time\"", ["\"Sorry, sorry\"", "\"I know this is annoying\"", "\"This is probably stupid\""], "Gratitude instead of apology."),
    QuizQ("When should you say \"I'll make it happen\"?", "Only when you will", ["Always, to sound strong", "Never", "When you're unsure"], "Accuracy, not bravado."),
    QuizQ("Someone takes a jab at you. A calm reply?", "\"What do you mean by that?\"", ["A cruel comeback", "Insult them back louder", "Storm off and complain later"], "Calm and short ends it."),
    QuizQ("Before giving your view in a disagreement, first…", "Summarize their point fairly", ["Interrupt with your view", "Point out their flaws", "Raise your voice"], "People argue harder when unheard."),
    QuizQ("Which is a clear request?", "\"Could you handle dinner on Tuesdays?\"", ["\"It'd be nice if someone helped\"", "\"I guess I'll do it all again\"", "\"You never help\""], "Name it and make it specific."),
    QuizQ("A disagreement has no winner yet. What's fine?", "\"Let's think about it and come back to it\"", ["Keep arguing until someone gives up", "Never mention it again", "Bring up old mistakes"], "You can pause without a winner."),
    QuizQ("\"You're wrong\" becomes…", "\"I see it differently\"", ["\"You're an idiot\"", "\"Whatever\"", "\"Fine\""], "Talk about the issue, not the person."),
    QuizQ("Why ask directly instead of hinting?", "It respects both people and avoids resentment", ["Hints are rude", "Direct asks always get a yes", "It makes you look important"], "Hints rarely work."),
  ]),
];
