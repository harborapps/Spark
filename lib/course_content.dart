// People course. Every lesson is original.
// Each lesson: a short version, a longer "Explain" version, and one thing to try.

/// A worked example: a weaker and a stronger version, with a note.
/// Chat lines start with "me|" or "them|"; anything else shows as plain text.
class Ex {
  final List<String> weak;
  final List<String> strong;
  final String note;
  const Ex(this.weak, this.strong, this.note);
}

class Lesson {
  final String part;
  final String title;
  final String short;
  final String explain;
  final String tryThis;
  final Ex? ex;
  const Lesson(this.part, this.title, this.short, this.explain, this.tryThis,
      {this.ex});
}

/// A course module groups lessons by their [parts] and has its own quiz.
class Module {
  final String id;
  final String title;
  final String blurb;
  final List<String> parts;
  final String quizId;
  const Module(this.id, this.title, this.blurb, this.parts, this.quizId);
}

const courseName = 'The People Course';
const courseIntro =
    'Short lessons on people, dating, friendship, confidence and discipline, built '
    'for a sober, honest life. Read one a day, try the action, tick it off, and '
    'take each module’s quiz once you’ve finished it.';

const modules = [
  Module('relationships', 'Relationships',
      'Attraction, flirting, starting conversations and how dating unfolds.',
      ['101', '102', '103', 'Bonus'], 'course'),
  Module('read', 'Reading people',
      'What interest really looks like, in texts and in person, and how to stop guessing.',
      ['read'], 'm_read'),
  Module('plans', 'From texting to real life',
      'Turn conversations into plans, ask clearly, define things, and leave well.',
      ['plans'], 'm_plans'),
  Module('talk', 'Conversation',
      'Questions that go somewhere, listening people feel, stories and humor.',
      ['talk'], 'm_talk'),
  Module('friends', 'Friendship and belonging',
      'How adult friendships form, deepen and last, and how to be the connector.',
      ['friends'], 'm_friends'),
  Module('mind', 'Confidence and mindset',
      'Social nerves, rejection, self-talk and comparison, handled honestly.',
      ['mind'], 'm_mind'),
  Module('bounds', 'Boundaries and conflict',
      'Saying no, hard conversations, repair, and taking criticism well.',
      ['bounds'], 'm_bounds'),
  Module('direction', 'Discipline and direction',
      'Systems over motivation, a sober social life, money and purpose.',
      ['direction'], 'm_direction'),
  Module('doubts', 'Doubts that hold you back',
      'Identity before scripts, and honest answers to the worries that stop men from starting: age, time, past failures, money and feeling boring.',
      ['doubts'], 'm_doubts'),
  Module('pace', 'Pace and investment',
      'Matching effort, the truth about sign lists, reply pace, protest behavior, learning someone and the green flags worth waiting for.',
      ['pace'], 'm_pace'),
  Module('r_presence', 'Presence and small things',
      'The everyday habits people notice, and the thoughtful gestures that make you easy to be around.',
      ['r_presence'], 'm_presence'),
];


const repairModules = [
  Module("rp_self", "Your side of it",
      "Know your own patterns, triggers and part in things before trying to fix the relationship.",
      ["rp_self"], "rp_self"),
  Module("rp_talk", "Talking so you are heard",
      "Bring up hard things gently and clearly, so the other person can actually take them in.",
      ["rp_talk"], "rp_talk"),
  Module("rp_listen", "Listening so they feel heard",
      "Reflect, validate and stay curious, so the other person feels understood instead of judged.",
      ["rp_listen"], "rp_listen"),
  Module("rp_conflict", "Fighting fair",
      "A calmer way through disagreements, including when to pause and how to repair mid-argument.",
      ["rp_conflict"], "rp_conflict"),
  Module("rp_trust", "Rebuilding trust",
      "What breaks trust, what a real apology looks like, and how trust is earned back over time.",
      ["rp_trust"], "rp_trust"),
  Module("rp_reconnect", "Reconnecting",
      "Rituals, appreciation and shared time that bring closeness back, including at a distance.",
      ["rp_reconnect"], "rp_reconnect"),
  Module("rp_connect", "Conflict to connection",
      "Break the chase-and-retreat cycle, connect before you solve, start soft, and settle small things fast.",
      ["rp_connect"], "rp_connect"),
  Module("rp_steady", "Steady, not pressuring",
      "Why chasing backfires, how to settle yourself, and how reliability and short ownership make you safe to be around.",
      ["rp_steady"], "rp_steady"),
  Module("rp_letgo", "Space, endings and letting go",
      "Respecting space or a no, stepping back when they have moved on, and getting your own life back.",
      ["rp_letgo"], "rp_letgo"),
  Module("rp_safe", "Feeling safe together",
      "Six patterns that make a partner feel unsafe, four ground rules, emotional blackmail and how to answer it, and the small things that add up.",
      ["rp_safe"], "rp_safe"),
];

const speakModules = [
  Module("sp_voice", "Clear speech",
      "Pace, pauses, finishing your words, breath and tone, so people catch everything you say.",
      ["sp_voice"], "sp_voice"),
  Module("sp_think", "Clear thinking",
      "Know your point, give it a shape, and explain things so they land the first time.",
      ["sp_think"], "sp_think"),
  Module("sp_pressure", "Speaking under pressure",
      "Think on your feet, handle nerves, and hold your own in groups and hard moments.",
      ["sp_pressure"], "sp_pressure"),
  Module("sp_words", "Precise words",
      "Choose exact words over big ones, cut hedges, and grow your vocabulary in a way that sticks.",
      ["sp_words"], "sp_words"),
  Module("sp_direct", "Direct, not harsh",
      "Words that sound sure, calm answers to put-downs, disagreeing without a fight and asking for what you need.",
      ["sp_direct"], "sp_direct"),
];

const coursePrinciple =
    'Nothing here is a trick. Every lesson works because it makes you clearer, '
    'kinder or easier to know, and it should still feel right if she knew exactly '
    'what you were doing.';

const lessons = [
  // ---------- 101: the basics ----------
  Lesson('101', 'Why plans fall through',
      'Vague plans fall through. Specific, easy plans happen. If she cancels twice without offering another time, that is your answer.',
      'People rarely cancel something specific and low-pressure that they were looking forward to. "Coffee sometime" has no time, place or reason, so it fades. '
          '"Thursday at 6, the coffee place on Main" is easy to say yes to and easy to keep. Confirm the day before with a short, friendly message. '
          'If she cancels and offers a new time, great. If she cancels twice without offering one, take it as a polite no and stay friendly.',
      'Turn your next "we should hang out" into a day, a time and a place.'),
  Lesson('101', 'Flirting, lightly',
      'Flirting is playful, warm attention with a little interest showing. Keep it light, and match her energy rather than pushing past it.',
      'Good flirting is mostly teasing gently, noticing something specific about her, and letting a little interest show in your tone and eye contact. '
          'It works best with women you already know from your regulars, where there is trust. Watch her response: if she plays along, you can turn it up a little; '
          'if she goes quiet or polite, ease off and stay friendly. Flirting is an invitation she can decline, never pressure.',
      'Give one specific, genuine compliment about a choice she made (not her body), then ask about it.'),
  Lesson('101', 'Starting a conversation',
      'Start with something you both share right now: the place, the event, the task. Ask an open question, then listen.',
      'The easiest openers come from the shared moment: "How long have you been coming to this?" or "What did you think of the speaker?" '
          'At your regulars you have a built-in reason to talk every week, so there is no need for a big approach. '
          'Ask open questions, follow up on what she actually says, and share a little about yourself too. '
          'End while it is still going well; it leaves both of you wanting to talk again.',
      'At your next regular, start one conversation with someone new using the shared moment.'),
  Lesson('101', 'Understanding her as a person',
      'There is no single "how women think." Get curious about how this woman thinks: what she cares about, how she spends her time, what she is working toward.',
      'General rules about women or men are rough averages at best and stereotypes at worst. They make you guess instead of listen. '
          'The useful skill is curiosity: ask about her work, her week, what she is excited about, and remember the answers. '
          'People feel attracted to someone who actually sees them. That comes from paying attention, not from theories.',
      'Remember one detail someone tells you this week and ask about it next time you see them.'),

  // ---------- 102: going deeper ----------
  Lesson('102', 'Where attraction comes from',
      'Attraction mostly comes from how you live: energy, steadiness, direction and kindness. Build those and the rest gets easier.',
      'First impressions take in your energy, posture, grooming and how you treat people around you, before any words. '
          'Over time, attraction grows from seeing someone keep promises, have direction and be good company. '
          'That is why this program puts most of its effort into Foundations: daily habits change what she sees without you trying to show off.',
      'Pick the one Foundations habit you skip most often and do it every day this week.'),
  Lesson('102', 'Reading body language',
      'Look for clusters, not single signs: open posture, facing you, relaxed smiling and staying in the conversation usually mean comfort.',
      'One gesture means little; crossed arms might just mean cold. Look for several signs together and for changes over time. '
          'Comfort looks like facing you, relaxed shoulders, real smiles, asking you questions back and staying when she could leave. '
          'Discomfort looks like angling away, short answers, checking her phone or looking for an exit. '
          'Your own body language matters too: stand tall, keep your hands relaxed, and put your phone away.',
      'In your next three conversations, notice whether the other person is turned toward you or away.'),
  Lesson('102', 'Confidence you earn',
      'Real confidence is trust in yourself, built by keeping promises to yourself. A calm minute before you walk in helps too.',
      'Confidence that holds up comes from evidence: you said you would train, and you did; you said you would show up, and you did. '
          'Before a social event, try a calm minute: breathe in for 4, out for 6, five times, then picture yourself walking in relaxed and saying hello to one person. '
          'Nerves are normal. You do not need to get rid of them, just walk in anyway.',
      'Before your next event, do the calm minute in the car or at the door.'),
  Lesson('102', 'How dating actually unfolds',
      'Most good relationships grow in steps: knowing each other in a group, a one-on-one plan, a few dates, then a clear conversation about what you both want.',
      'Rushing skips the part where trust gets built; stalling leaves things unclear. A healthy pace looks like this: '
          'get to know her in your shared world, invite her to something one-on-one, follow up within a day with a specific next plan, '
          'and after a few dates, say plainly what you are looking for and ask what she wants. Clarity early saves both of you time.',
      'Write down, in one sentence, what kind of relationship you want right now.'),
  Lesson('102', 'Knowing when to move on',
      'Interest shows up as effort: she replies, says yes, or offers another time. If the effort only comes from you, step back.',
      'Chasing someone who is unsure rarely changes her mind, and it costs you time and self-respect. '
          'Ask once, clearly. A vague answer or repeated "maybe" usually means no. Stay friendly, keep showing up to your regulars, '
          'and put your energy into the people who meet you halfway.',
      'Look at where you are putting in all the effort. Decide whether to step back.'),
  Lesson('102', 'Signs of interest, and why you still ask',
      'Long eye contact, finding reasons to talk, and remembering details can all show interest. They never replace asking clearly and hearing her answer.',
      'Signals are hints, not permission. People are friendly for many reasons. '
          'If you think there is interest, make a clear, easy invitation: "I enjoy talking with you. Want to get coffee Saturday?" '
          'Her answer is the only signal that counts. A yes is great; a no, handled warmly, keeps your reputation and your regulars intact.',
      'Next time you think someone is interested, check yourself: what would a clear, easy invite sound like?'),
  Lesson('102', 'Patterns from your past',
      'How you were treated growing up and in past relationships shapes what feels normal now. Notice the patterns that do not serve you.',
      'Some people chase partners who are unavailable; others pull away when things get close. Those patterns often started long ago and feel natural, not chosen. '
          'Notice when you keep ending up in the same situation. Ask what it reminds you of, and what you would choose if it were not on autopilot. '
          'Talking it through with a trusted friend or a counselor can help.',
      'Write down one relationship pattern you would like to stop repeating.'),
  Lesson('102', 'Asking for her number',
      'Ask for her number with a reason: a plan you mentioned. "Let me get your number so I can send you the details" is natural and easy.',
      'A number with no plan behind it often goes nowhere. Tie it to something real: the hike on Saturday, the game night, the book you talked about. '
          'Ask simply and accept the answer either way. Then message within a day with the details, so the conversation has somewhere to go.',
      'Next time you mention a plan, offer to send the details and ask for her number.'),
  Lesson('102', 'Beliefs worth checking',
      'Beliefs like "I have to be rich first" or "nice guys finish last" quietly steer what you do. Check each one against real life.',
      'Most unhelpful dating beliefs are half truths. Being kind is not the problem; being vague, passive or needy is. '
          'Money helps with stability, but direction and steadiness matter more than a number. '
          'For each belief, ask: is it fully true? Who do I know who proves it wrong? What would I do differently if I dropped it?',
      'Write down one belief about dating you hold, and one real example that goes against it.'),
  Lesson('102', 'Getting over a breakup',
      'Expect it to hurt for a while. Keep your routine, lean on friends, limit checking her socials, and give it time before dating again.',
      'Grief after a breakup is normal, even when it was the right call. Your daily habits and regulars give you structure when everything else feels off. '
          'Mute or unfollow for a while so you are not reopening the wound. Write down what you learned and what you want next time. '
          'If the low mood does not lift after a few weeks, talk to someone you trust or a counselor.',
      'If you are getting over someone, mute their socials and keep your regulars this week.'),
  Lesson('102', 'Building real value',
      'Being worth knowing means a life with direction, people who trust you, and kindness, not status, flashing money or acting aloof.',
      'Status games can work briefly, but they attract people who play status games. '
          'Real value is what you bring into someone\'s life: steadiness, fun, honesty, and help when it matters. '
          'It shows in how your friends talk about you and how you treat people who can do nothing for you.',
      'Do one useful thing for someone at a regular this week without being asked.'),

  // ---------- 103: next level ----------
  Lesson('103', 'Steady presence',
      'Grounded confidence looks like calm, direction and decisiveness: you know what you are doing this week, you make plans, and you stay steady when things go sideways.',
      'People feel at ease around someone who is not easily rattled. That steadiness comes from having a purpose you are working toward, a routine that holds, '
          'and the habit of making decisions instead of waiting to be told. In social settings it shows as suggesting the plan, slowing down when you speak, '
          'and staying kind under pressure. It is not dominance or coldness; it is being someone others can lean on.',
      'This week, be the one who suggests a specific plan to your friends, and follow through.'),
  Lesson('103', 'Your inner game',
      'Your inner game is how you talk to yourself before, during and after social moments. Treat a no as information, not a verdict on you.',
      'Most nerves come from making one conversation mean too much. Shift the goal from "she has to like me" to "I want to find out if we click." '
          'Then any answer teaches you something. Notice harsh self-talk after a miss and replace it with what you would tell a friend: '
          'you put yourself out there, here is what to try next time. Keep going to your regulars; repetition shrinks the fear faster than any pep talk.',
      'After your next awkward moment, write one kind, honest sentence about it and one thing to try next time.'),
  Lesson('103', 'A profile that shows your real life',
      'Use a clear, smiling, recent photo, then show what you actually do: friends, projects, outdoors, causes. A short bio says where, what and 2–3 interests.',
      'Photos do most of the work. Lead with a well-lit face shot with no sunglasses or hat, then add photos of you doing things, ideally with other people. '
          'Avoid group shots where it is hard to tell which one is you, and anything staged. Keep the bio short, specific and warm; '
          'one detail ("restoring an old truck", "learning to cook Thai") starts more conversations than a list of adjectives.',
      'Swap your weakest profile photo for one of you doing something you love.'),
  Lesson('103', 'From friends to more',
      'If you want more than friendship, change one thing: make a clear, one-on-one plan that feels like a date, and let her see your interest.',
      'Friendships stay friendships when nothing signals a change: group hangouts, vague texts, never any flirting. '
          'To move toward romance, invite her to something one-on-one in the evening or with a little intention behind it, like dinner or a drive to see the lights. '
          'Be warm and a little playful, and at some point say it plainly: "I like spending time with you, and I\'d like to take you on a real date." '
          'Respect her answer either way. A kind, clear question protects the friendship far better than years of hinting.',
      'If there is someone you are unsure about, plan one clearly date-like invitation to ask her to.'),
  Lesson('103', 'Being a great partner',
      'Once you are dating, the basics matter most: pay attention, keep your word, talk openly about what you each want, and always check in rather than assume.',
      'Closeness grows from trust. Notice what she enjoys and remember it, show up when you said you would, and talk about expectations early instead of guessing. '
          'With physical closeness, go at a pace you are both comfortable with, ask and listen, and treat her comfort as more important than any plan. '
          'Good partners keep growing on their own too: your habits, friends and goals still matter once you are together.',
      'Think of one way you can show more attention to someone you care about this week.'),

  // ---------- bonus ----------
  Lesson('Bonus', 'Owning your day',
      'Decide the night before: wake time, your 3 most important tasks, and when you will train. Do the hardest task first.',
      'A day you planned feels very different from a day that happens to you. Each evening, set tomorrow\'s wake time, pick 3 priorities, and block your workout. '
          'In the morning, skip the phone for the first 30 minutes and start on the hardest task. '
          'Momentum carries into everything else, including how you show up socially.',
      'Tonight, write tomorrow\'s wake time and your top 3 tasks.'),
  // ---------- Reading people ----------
  Lesson('read', 'Read the effort, not the words',
      'Words over text cost nothing. Effort costs time: starting conversations, asking questions back, suggesting plans, and showing up. Count that.',
      'A warm “haha yes we should!” and a short “free Thursday?” can mean opposite things. The first costs nothing; the second is a plan. '
          'Watch four kinds of effort: who starts conversations, who asks questions back, who proposes a time, and whether plans actually happen. '
          'Someone high on these is interested even if their texts are short. Someone low on them is not invested yet, however friendly the words. '
          'This also works for friendships and work contacts: effort is the honest signal everywhere.',
      'Scroll back two weeks with one person. Count who started each conversation and who suggested each plan.',
      ex: Ex(['me|Did I do something? You’ve been quiet', 'them|lol no just busy'],
          ['them|How did the interview go??', 'them|Also free Thursday if you still want tacos'],
          'The second message asks a question and proposes a plan unprompted. That is effort.')),
  Lesson('read', 'Patterns, not moments',
      'One slow reply is noise. Three or four signs pointing the same way over a few weeks are a pattern. Judge the pattern.',
      'Everyone has busy days, bad moods and dry spells. Reacting to single moments makes you anxious and makes you misread people. '
          'Zoom out: over the last few weeks, is effort rising, steady or fading? Did something change, like a new job or a hard week, that explains it? '
          'A fading pattern is information, not an insult. A rising one is your cue to invite. '
          'Write the pattern down if you catch yourself spiraling; it is calmer on paper.',
      'Next time a reply feels off, wait a day and look at the last three weeks before you react.'),
  Lesson('read', 'Reading the room in person',
      'In person, look for clusters: facing you, asking follow-ups, staying longer than planned. When unsure, ask. Signals are hints, never permission.',
      'Comfort shows up as several things at once: body turned toward you, relaxed shoulders, easy laughter, questions back, and lingering when she could leave. '
          'Slow down when you see a cluster the other way: short answers, angling away, checking the phone or the door. '
          'Context matters. Someone tired, cold or shy can look closed while being interested, which is why clusters and changes over time beat single gestures. '
          'Interest is never permission for touch. Physical contact should be clearly welcome, and asking is always fine.',
      'In your next group setting, notice who leans in when you talk and who drifts away. Adjust who you spend time with.'),
  Lesson('read', 'Your own signals',
      'People read you too. Phone away, facing them, steady eye contact and real follow-up questions say “I’m interested in you” before you say it.',
      'Most people underestimate how much they show. Half-listening while checking a phone tells someone they are second place. '
          'Small changes do a lot: put the phone face down or away, turn your shoulders toward the person, and ask a second question about their answer. '
          'Your tone matters more than your words. A relaxed, unhurried voice reads as confident; rushing reads as nervous. '
          'If you are nervous, it is fine to say so lightly. Honesty is disarming.',
      'For one day, keep your phone out of sight in every conversation and notice how they go.'),

  // ---------- From texting to real life ----------
  Lesson('plans', 'Texting is the hallway',
      'Texting gets you to the door. Time together is the room. Keep texts for a bit of banter and logistics, and save the real talk for in person.',
      'Long threads feel like progress, but you can text someone for months and still be strangers. '
          'A simple rhythm works: a little back and forth, a specific invite with a day, a time and a place, then confirm. '
          'If a text conversation is going great, that is the moment to suggest meeting, not to keep it going for three more hours. '
          'This works for friends too: the friend you text daily but never see is drifting.',
      'Turn your next “we should…” into a plan with a day, a time and a place.',
      ex: Ex(['me|We should get food sometime', 'them|Yeah def!'],
          ['me|Tacos at Rosa’s Thursday at 7? I’ll grab a table', 'them|Yes! See you there'],
          'Day, time, place. Nothing left to negotiate.')),
  Lesson('plans', 'Match effort, stop chasing',
      'Reply at about the length and energy they send. Don’t send a second message until they answer the first. Leave room for them to invest.',
      'When one person sends three messages for every one back, both people feel it. The chaser gets anxious; the other person feels pressure or gets used to not trying. '
          'Matching is not playing it cool. It is leaving space so you can actually see what they want. '
          'If you planned the last two hangouts, let them suggest the next. If you asked the last question, let them carry the next beat. '
          'The cure for chasing is a full life: when your days are busy with things you care about, a slow reply is just a slow reply.',
      'For one week, never double-text. Notice who fills the space.',
      ex: Ex(['me|Hey!', 'me|How was your day?', 'me|Oh you’re probably busy haha'],
          ['me|Hope the presentation went well. Tell me how it went when you’re free'],
          'One warm, complete message that doesn’t need an instant reply.')),
  Lesson('plans', 'Ask clearly, skip the reassurance loop',
      'Say what you want in one sentence, with no apology and no escape hatch. Then be fine with either answer.',
      'Clear asks feel risky but are kinder: easy to answer, easy to decline. Hiding an invite inside a joke or three apologies makes it hard for anyone to say yes. '
          'Drop the reassurance habits: “are we good?”, “are you mad?”, over-explaining a simple message. They signal anxiety and put the other person in charge of your mood. '
          'If something genuinely worries you, raise it calmly in person, once.',
      'Rewrite your last invite in one sentence with no apology.',
      ex: Ex(['me|Sorry if this is weird but would you maybe want to get dinner sometime? No pressure lol'],
          ['me|I’d like to take you to dinner Friday. Are you in?'],
          'Short, warm, clear. Easy to answer either way.')),
  Lesson('plans', 'Defining the relationship',
      'After real time together, say what you want and ask what they want. Talk about your feelings, not their behavior, and be ready for any answer.',
      'Situationships stall because nobody says anything. Hinting feels safe, but it keeps both people guessing for months. '
          'Good timing: you have spent real time together in person, you notice you want more, and you would rather know than guess. '
          'Good form: in person or on a call if you can, about you rather than an accusation, ending with a real question, and no ultimatums. '
          'A yes is great. A no or “I don’t know” is information you did not have yesterday, and it frees your time.',
      'Write the one sentence you would want to say. Say it out loud once so it’s ready.',
      ex: Ex(['me|So what are we even doing? You never text first'],
          ['me|I really like spending time with you and I’d like it to be more than friends. How do you feel about that?'],
          'About you, not their behavior, with a real question at the end.')),
  Lesson('plans', 'Leaving with dignity',
      'When the answer is no, or effort only flows one way, step back. Quietly if little was said; with one kind message if something was real.',
      'Walking away is not losing. It is choosing where your time goes. '
          'Signs it is time: you said what you want and got a no or a long maybe, you stopped initiating and nothing came back, or you feel worse after most conversations. '
          'If nothing much was ever said, simply stop initiating and stay friendly. If there was something real, send one warm, clear message with no blame. '
          'Then protect your regulars: stay polite and normal there, so your social life survives.',
      'If you are unsure about someone, stop initiating for two weeks. Their next move will make the decision easier.',
      ex: Ex(['me|Clearly you don’t care so I’m done. Have a nice life'],
          ['me|I’ve enjoyed our time together. I want more than this is, so I’m going to step back. No hard feelings, I wish you the best'],
          'Warm, clear, no blame. You leave the way you’d want to be remembered.')),

  // ---------- Conversation ----------
  Lesson('talk', 'Questions that go somewhere',
      'The second question matters more than the first. Ask about their answer: why, how, what was that like. That is where real conversation starts.',
      'Most small talk stalls because each question starts a new topic. “What do you do?” then “Where are you from?” feels like an interview. '
          'Instead, follow the thread: “What got you into that?”, “What’s the hardest part?”, “What would you do if you weren’t doing it?” '
          'Move from facts to feelings to meaning over time: what they do, what they like about it, why it matters to them. '
          'Share something of your own after a couple of questions so it is a conversation, not an interrogation.',
      'In your next conversation, ask at least two follow-up questions about the same topic before changing it.'),
  Lesson('talk', 'Listening people can feel',
      'Listening isn’t waiting to talk. Reflect back what you heard, ask about it, and let pauses be. People remember how heard they felt.',
      'Three habits make listening visible: summarize in a few words (“So the move was harder than you expected”), name the feeling you notice (“That sounds frustrating”), and ask one more question. '
          'Resist topping their story with yours, jumping to advice, or filling every pause. A short silence often brings out the real answer. '
          'If they want advice, they will usually ask. If you are unsure, ask: “Do you want ideas, or just to vent?”',
      'Today, before giving any opinion, repeat back what someone said in your own words.'),
  Lesson('talk', 'Stories and open loops',
      'A good story has a setup, a moment of tension, and a payoff. Opening a loop gets attention; closing it builds trust. Always pay it off.',
      'Spark’s hooks work in conversation too: “The weirdest thing happened at the hardware store” makes people lean in. '
          'Keep stories short: where you were, what went wrong or surprised you, how it turned out, and why it mattered. Cut every detail that doesn’t serve the ending. '
          'Leaving a loop open on purpose, like “I’ll tell you how the build turns out”, gives people a reason to come back. But close it next time. '
          'An open loop you never close feels like a tactic.',
      'Prepare one 60-second story from this week, with a clear ending. Tell it to someone.'),
  Lesson('talk', 'Humor and teasing, kindly',
      'Light teasing builds closeness when it is about something small and chosen, never about looks, weight or insecurities. Laugh at yourself first.',
      'Playful humor signals comfort. The safe zone is choices and situations: their terrible coffee order, your own failed DIY project. '
          'Watch the reaction. If they laugh and tease back, you can play. If they go quiet, apologize lightly and move on. '
          'Self-deprecating humor works in small doses; too much reads as low confidence. '
          'Humor is never a cover for a real criticism. Say real things plainly.',
      'Make one light, kind joke about yourself today, then move the attention back to the other person.'),

  // ---------- Friendship and belonging ----------
  Lesson('friends', 'Friendship takes hours',
      'Research suggests it takes roughly 50 hours together to go from acquaintance to casual friend, and 200 or more for a close friend. Repetition does the work.',
      'Adults lose friends mostly because the built-in time disappears: no school, no dorm, fewer shared routines. '
          'Friendship needs three things: repeated contact, unplanned time, and a setting where people can let their guard down. Your weekly regulars give you all three. '
          'Don’t judge a new connection by one great or awkward conversation. Judge it after a dozen meetings.',
      'Count how many hours you spent with friends last week. Pick one regular to protect next week.'),
  Lesson('friends', 'From acquaintance to friend',
      'Most acquaintances stay acquaintances because nobody makes the first invite. Be the one who says “Want to grab food after?”',
      'The jump from “person I see at the gym” to “friend” almost always starts with one small invite outside the usual setting. It feels risky, but most people are quietly hoping someone else will ask. '
          'Start small: food right after, a related event, helping with a project. '
          'Share a little more each time, and match what they share back. Closeness grows in small, reciprocal steps, not one big confession.',
      'Invite one acquaintance to something small outside your usual setting this week.'),
  Lesson('friends', 'Keeping friends',
      'Friendships fade from neglect, not conflict. A recurring ritual and a quick check-in every few weeks keep them alive.',
      'The friends who last usually have a rhythm: a monthly breakfast, a weekly game, a yearly trip. Rituals remove the planning work. '
          'Between meetups, small touches count: sending something that reminded you of them, remembering a big day, asking how the thing they were worried about turned out. '
          'Show up when it matters most: moves, losses, celebrations. Those moments build more loyalty than a hundred casual hangouts.',
      'Set up one recurring plan with a friend, with a fixed day.'),
  Lesson('friends', 'Being the connector',
      'The person who brings people together becomes the center of a social circle. Host, introduce people, and make newcomers feel welcome.',
      'Every group has someone who organizes and someone who notices the person standing alone. Be both. '
          'Introduce people with a hook: “You two both restore old electronics.” Then step back and let them talk. '
          'Hosting doesn’t need to be fancy: a cookout, a game night, a build night. Consistency beats polish. '
          'Connectors get invited to more things, hear about more opportunities, and meet more people, partners included.',
      'At your next gathering, introduce two people who don’t know each other, with a reason they should talk.'),

  // ---------- Confidence and mindset ----------
  Lesson('mind', 'Climbing the comfort ladder',
      'Social nerves shrink with practice, not avoidance. Make a ladder of small steps, from easy to hard, and climb one rung at a time.',
      'Avoiding what scares you feels good now and makes it bigger later. Facing it in small, repeated doses teaches your nervous system that it is safe. '
          'Build a ladder: say hi to a cashier, ask a stranger for a recommendation, chat at a regular, invite someone to food, host an event. '
          'Stay on a rung until it feels boring, then step up. Expect some nerves every time; the goal is to act anyway, not to feel nothing. '
          'If anxiety is heavy or constant, a therapist who works with social anxiety can speed this up a lot.',
      'Write a 5-step comfort ladder for yourself and do step 1 today.'),
  Lesson('mind', 'Rejection is information',
      'A no is about fit, timing or their situation far more often than your worth. Take it warmly, learn what you can, and keep your next ask.',
      'Everyone who has a full social life has been turned down a lot. They just kept asking. '
          'Separate the ask from your identity: you made a clear, kind invitation. That was the win. Their answer is information about fit. '
          'Respond with warmth (“No worries, glad I asked”) and keep things normal next time you see them. That grace is remembered. '
          'Track asks made, not yeses. The yeses follow the asks.',
      'Make one ask this week where a no is possible. Count it as a win whatever the answer.'),
  Lesson('mind', 'Talking to yourself like a coach',
      'Notice harsh self-talk, then rewrite it the way a good coach would: honest about the mistake, clear about the next step.',
      'Thoughts like “I always mess this up” or “I’m boring” feel like facts but are usually exaggerations. '
          'Catch them, then check: is it fully true? What would I say to a friend who said this? What is one thing I can do next? '
          'A coach doesn’t lie (“that was perfect”) or crush (“you’re hopeless”). They say: “That conversation stalled. Next time, ask a follow-up.” '
          'Over weeks, this rewrites the voice in your head.',
      'Write down one harsh thought you had this week and rewrite it as a coach would.'),
  Lesson('mind', 'Your own lane',
      'Comparing your behind-the-scenes to others’ highlight reels is a losing game. Compare yourself to who you were 12 weeks ago.',
      'Social media shows everyone’s best moments, carefully chosen. It is not a fair measure. '
          'Use your scorecard instead: are you showing up more, talking to more people, keeping more promises than three months ago? '
          'If someone’s life inspires you, ask what one habit of theirs you could borrow. Envy turns into a plan. '
          'If certain accounts reliably make you feel worse, mute them. You are allowed to curate your inputs.',
      'Mute three accounts that make you feel worse about your life.'),

  // ---------- Boundaries and conflict ----------
  Lesson('bounds', 'Saying no without the guilt',
      'A clear, kind no is a gift: it protects your time and makes your yes mean something. Keep it short and skip the long excuses.',
      'People who can’t say no end up resentful, overbooked and less reliable. '
          'A good no is warm, brief and final: “Thanks for asking, I can’t make it this time.” You don’t owe a detailed reason. Long excuses invite negotiation. '
          'If you want to keep the door open, offer what you can do: “I can’t help Saturday, but I can drop off the ladder Friday.” '
          'This includes drinks: “I’m good with a soda” is a complete answer.',
      'Say one clean no this week, without an excuse.',
      ex: Ex(['me|Ugh I’m so sorry, I would totally come but I have this thing and also I’m kind of tired and…'],
          ['me|Thanks for the invite. I can’t make it this time, have a great night'],
          'Warm, short, no negotiation.')),
  Lesson('bounds', 'Hard conversations',
      'Raise one issue at a time, in person, calmly. Describe what happened, how it affected you, and what you’d like. Then listen.',
      'Most conflicts grow because nobody raises them, then they explode all at once. '
          'A simple shape: “When X happened, I felt Y. Going forward, could we Z?” Stick to one specific event, not “you always.” '
          'Pick a calm time, not in the heat of the moment, and not over text if you can avoid it. '
          'Then genuinely listen to their side. You might learn something that changes your view, and that is a good outcome too.',
      'Think of one small thing that’s been bothering you. Write it in the “When X, I felt Y, could we Z” shape.'),
  Lesson('bounds', 'Repair after conflict',
      'Strong relationships aren’t the ones without conflict; they’re the ones that repair well. A real apology names what you did and what you’ll change.',
      'Weak apologies sound like “sorry you feel that way” or “sorry, but…”. They protect you, not the relationship. '
          'A real one has three parts: what you did, how it likely affected them, and what you will do differently. No excuses attached. '
          'If you were wronged, accepting a sincere apology gracefully matters just as much. Repair is a two-person skill. '
          'Check back later: “Are we good after last week?” shows you care about the relationship, not just winning.',
      'If you owe someone an apology, give a three-part one this week.'),
  Lesson('bounds', 'Taking criticism well',
      'When someone criticizes you, get curious before you get defensive. Ask for an example, thank them, and decide later what to keep.',
      'Defensiveness is automatic; curiosity takes practice. In the moment, slow down and ask: “Can you give me an example?” '
          'You don’t have to agree on the spot. “Thanks, let me think about that” is a strong answer. '
          'Later, sort it: what is true, what is partly true, what is about them. Keep the useful part. '
          'People who take feedback well get more of it, and grow faster than everyone around them.',
      'Ask someone you trust: “What’s one thing I could do better?” Thank them, then think about it for a day.'),

  // ---------- Discipline and direction ----------
  Lesson('direction', 'Systems beat motivation',
      'Motivation comes and goes. Design your environment so the right thing is easy: clothes laid out, phone outside the bedroom, healthy food in sight.',
      'Willpower is a poor plan. People who seem disciplined usually just have better setups. '
          'Make good habits obvious and easy: gym bag by the door, book on the pillow, water bottle on the desk. '
          'Make bad habits hard: apps logged out, junk food not in the house, phone charging in another room. '
          'Attach new habits to existing ones: after coffee, 10 minutes of reading. After work, change into gym clothes.',
      'Make one change to your home tonight that makes tomorrow’s habit easier.'),
  Lesson('direction', 'A sober social life',
      'Sobriety and a full social life go together fine. Plan the drink you’ll order, choose activities over bar-sitting, and leave when you’re ready.',
      'The hardest part is usually the first few events and the question “why aren’t you drinking?” A short, calm answer works: “I don’t drink, I feel better without it.” '
          'Have your order ready: soda and lime, NA beer, mocktail. A drink in hand ends most questions. '
          'Choose plans built around doing something: hikes, games, sports, cooking, trivia. Late nights at bars get less fun sober, and that is useful information. '
          'Have your own ride and leave when the night turns sloppy. A strong early exit is a skill.',
      'Write your one-line answer to “why aren’t you drinking?” and practice it once.'),
  Lesson('direction', 'Money as stability',
      'Money in this program isn’t about showing off. It’s about calm: a cushion for surprises, spending that matches your values, and a plan you stick to.',
      'Financial stress leaks into everything: mood, sleep, patience with people. '
          'The basics are dull and powerful: know where your money goes each month, build an emergency cushion, avoid high-interest debt, and invest steadily for the long term. '
          'Spend on what matters to you, like experiences with friends, tools for your projects, and health, and cut what doesn’t. '
          'Stability reads as attractive because it is calm, not because it’s flashy.',
      'Look at last month’s spending and find one thing to cut and one thing that was worth every dollar.'),
  Lesson('direction', 'Knowing what you’re for',
      'Direction is attractive and steadying. Write down your top values and one goal for this year in each part of life, then check your weeks against them.',
      'People with direction are easier to be around: they make decisions faster, waste less time, and have something to talk about. '
          'Pick 3 to 5 values you actually live by, like honesty, building, family or health. '
          'Set one goal for the year in a few areas of life: body, work or money, friends, mind, purpose. Keep them small enough to measure. '
          'Once a week, ask: did my calendar match my values? Adjust next week, not your whole life.',
      'Write your top 3 values and one goal for the next 90 days.'),
  // ---------- Former Reset course. The Reset tab moved to Shell; these
  // lessons stay in the list only so saved progress (stored by position) stays
  // valid. Only the r_presence lessons are still shown (People tab). ----------
  Lesson("r_routine", "Win the first hour",
      "Keep your phone away for the first 30 to 60 minutes after you wake. Drink water, move for 10 minutes, and let your first win of the day come from you, not a screen.",
      "The first thing you do sets the tone. Starting with messages, news or social media hands your attention to other people before you have chosen anything. Start small: 30 phone-free minutes, then build to an hour. Fill it with water, light movement, daylight and one useful task. Put the phone on a charger outside your bedroom and use a cheap alarm clock so the habit takes no willpower.",
      "Tomorrow, keep your phone out of reach for the first 30 minutes after you get up."),
  Lesson("r_routine", "One task before breakfast",
      "Pick one small, useful task the night before and finish it early, before you eat or scroll. Under 20 minutes is fine. It is a small win your brain counts.",
      "Discipline grows from proof. Finishing one chosen task early gives you that proof before the day gets busy. Choose it the night before so there is nothing to decide in the morning: answer the email you are avoiding, do 15 minutes on a project, tidy one area. Keep it small enough that you will do it on a bad day too.",
      "Tonight, write down one task under 20 minutes to finish before breakfast tomorrow."),
  Lesson("r_routine", "A daily deep work block",
      "Give your most important work one protected block a day: phone out of reach, one tab open, a timer on, no switching tasks. Start with 30 minutes and build up.",
      "Most busy days are full of switching, which feels productive but drains energy and gets little done. One focused block beats a day of scattered effort. Set a timer, close everything you do not need, and put the phone in another room. Start at 30 to 45 minutes and work toward 90. When it is done, check it off; that check becomes something your brain starts to look forward to.",
      "Book one 45-minute focus block in your calendar for tomorrow and protect it."),
  Lesson("r_routine", "Earn your rewards",
      "Pick a few things you enjoy each day and have them after the work, not before. Your brain starts to link effort with reward.",
      "Easy pleasures like scrolling, snacks or shows are fine, but taken first they leave no reason to do the hard thing. Choose your top three daily rewards and attach each to a task: the show after the workout, the coffee out after the deep work block. Keep the rewards real and enjoyable. The goal is not to punish yourself, it is to put the good things in the right order.",
      "Write down three daily rewards and the task each one now comes after."),
  Lesson("r_routine", "Streaks, and never missing twice",
      "Track the days you complete your routine. Protecting a streak keeps you showing up. If you miss a day, the rule is simple: never miss two in a row.",
      "A visible streak turns a habit into something you do not want to break. A paper calendar or the tracker on the Today tab works. But all-or-nothing thinking kills habits: one missed day turns into a lost week. Missing once is normal. Missing twice starts a new pattern. On a bad day, do a smaller version so the chain keeps going.",
      "Decide what the \"bad day\" version of your routine is, so you never have a zero day."),
  Lesson("r_routine", "The night audit and shutdown",
      "Before bed, take three minutes: what did I finish, what was my hardest moment, what will I do tomorrow? Then write tomorrow’s list and circle the one task that matters.",
      "Ending the day on what you did, not what you missed, builds an identity of someone who gets things done. Writing tomorrow’s list also clears your head, which helps you switch off and sleep. Make the tasks specific (\"send the draft to Mike\", not \"work on project\") and circle the one that matters most. That is your first task after the morning window.",
      "Tonight, answer the three audit questions on the Today tab."),
  Lesson("r_reset", "Start with an honest audit",
      "You cannot fix what you will not look at. Rate the main areas of your life, name what you have been putting up with, and accept where you are without excuses.",
      "Resets fail when they skip this step and jump to new habits. Sit down for 15 minutes and rate your sleep, body, money, work, friendships, home and mind from 1 to 10. Ask: what have I learned to tolerate? What keeps going wrong? What am I pretending not to know? This is not about beating yourself up. It is about seeing the real starting point, so you put effort where it matters.",
      "Take the Life check on the Test tab and note your two lowest areas."),
  Lesson("r_reset", "Subtract before you add",
      "Before adding new habits, cut what drains you: a stop-doing list, fewer apps, fewer commitments, and closing the small open loops cluttering your head.",
      "Most people try to add five new habits on top of a full life, and nothing sticks. Make space first. Write a stop-doing list: things you do out of habit that cost more than they give. Then close your open loops: the unanswered message, the half-finished task, the appointment you keep meaning to book. Each one takes up mental space until it is done or dropped.",
      "Write a stop-doing list of three things, and close five small open loops today."),
  Lesson("r_reset", "Change your environment",
      "Your space shapes you more than willpower does. Make good habits easy and bad ones hard: clear your room, set out what you need, and hide what pulls you off track.",
      "You do not need more discipline if the right choice is the easy one. Put the gym bag by the door, the book on your pillow, and the phone charger in another room. Declutter one zone at a time: your desk, your bedroom, your phone’s home screen. A clean, simple space feels like a fresh start, and it removes dozens of small decisions every day.",
      "Pick one zone and clear it completely in the next 24 hours."),
  Lesson("r_reset", "The Sunday 10-minute plan",
      "Once a week, empty your head, rate last week, choose one priority and three tasks that move it forward, block time for them, and decide your boundaries in advance.",
      "Without a plan, by Wednesday you are reacting instead of choosing. Ten minutes on Sunday fixes most of that. Brain dump everything first. Rate last week honestly. Pick one anchor priority, then the three tasks that matter most, and give each a time slot: a task without a time is just a wish. Finally, decide what you will protect this week (sleep, training, one evening off) and what you will say no to.",
      "Do the Sunday plan on the Plans tab this week."),
  Lesson("r_reset", "A one-weekend reset",
      "You do not need January or a 90-day challenge. One focused weekend can clear your head, reset your space, plan your week and set one new habit tied to a cue.",
      "Friday night: clear the room you wake up in and empty your head onto paper. Saturday: a long walk somewhere green without your phone, then clean up your feed and plan your week. Sunday: write who you are becoming, pick one habit, and tie it to an existing cue (\"after coffee, I read 10 pages\"). Then repeat a short version every week so it does not fade.",
      "Put a weekend reset on your calendar within the next two weeks."),
  Lesson("r_reset", "Burnout is not laziness",
      "Avoiding heavy tasks, being busy but getting little done, finding small decisions exhausting and being hard on yourself can mean you are running on empty, not lazy.",
      "When you are depleted, pushing harder usually makes it worse. Slow down instead of stopping: fewer commitments, earlier nights, real meals, time outside. Reconnect with something that used to feel like you, such as an old hobby, a playlist or a walk you love. Lower the bar for a while and rebuild in small steps. If the heavy feeling lasts for weeks, talk to a doctor or counselor; that is a sign of strength, not failure.",
      "Take the Energy check on the Test tab and drop one commitment this week."),
  Lesson("r_rewire", "How old patterns change",
      "Patterns change in four steps: notice the old one, interrupt it, replace it with a new response, and repeat until the new one becomes the default.",
      "Your brain repeats what it has practiced because it saves energy, not because that is who you are. First, notice the pattern: the thought, feeling or trigger that starts it. Then interrupt it, for example by pausing, standing up or taking a breath. Replace it with a chosen action, and repeat it many times. Slipping back is normal; it means you get another repetition, not that you failed.",
      "Pick one pattern you want to change and write down its trigger and your new response."),
  Lesson("r_rewire", "Identity is built on evidence",
      "You do not become someone new by waiting to feel different. You become them by acting like them in small ways, every day, until you believe it.",
      "Every small promise you keep is evidence you can trust yourself. Every broken one is evidence you cannot. Make promises small enough to keep: ten push-ups, five pages, one phone-free hour. Keep a \"proof\" list or folder of small wins. On days doubt shows up, look at the evidence instead of the feeling.",
      "Start a proof list today and add one small win to it every day this week."),
  Lesson("r_rewire", "Catch the old story",
      "Notice the stories that run in your head, like \"nothing works for me\" or \"I always quit\". Then ask a better question: what would I do if I trusted myself?",
      "Old stories feel like facts because they are familiar. Catch them by writing them down when they show up. Ask: is this fully true? What evidence goes against it? Then change the language. \"What if it goes wrong?\" becomes \"What will I do if it goes right?\" Talk to yourself the way a good coach would: honest, but on your side.",
      "Write down one old story you tell yourself, and one fact that goes against it."),
  Lesson("r_rewire", "Guard your inputs",
      "What you watch, read and listen to every day shapes your mood, beliefs and habits. Unfollow what drains you and add what makes you better.",
      "A feed full of drama, outrage and other people’s highlight reels quietly trains you to feel anxious and behind. Go through who you follow and ask of each: does this make me better or worse? Unfollow or mute freely. Add inputs that pull you up: people building things, skills you want, books, long walks without audio. Your conversations and the people around you count as inputs too.",
      "Unfollow or mute ten accounts that leave you feeling worse."),
  Lesson("r_rewire", "Your own timeline",
      "Comparing your everyday life to other people’s best moments always leaves you feeling behind. There is no race. Compare yourself only to who you were last month.",
      "Someone your age just got engaged, launched a business or bought a house, and it can feel like you are losing. But you are seeing their highlights next to your ordinary days. The cure is knowing what you actually want, so other people’s wins stop being a scoreboard. Track your own progress and judge it against your past, not their present.",
      "Write down three things that are better in your life than they were a year ago."),
  Lesson("r_rewire", "Spotting quick-fix promises",
      "Be wary of anything promising a total change overnight, a magic text, a secret powder or a destiny based on your birth date. Real change is slower and less exciting.",
      "Quick-fix promises are built to sell: a countdown timer, a dramatic before-and-after, and a \"link in bio\". Warning signs include guarantees of fast results, pressure to buy now, stories you cannot check, and claims that one trick fixes everything. The things that actually work are boring and free: sleep, movement, real meals, kept promises, honest conversations and time.",
      "Next time an ad promises a fast fix, name the warning signs before you click."),
  Lesson("r_direction", "A curiosity list",
      "If you do not know what you want, stop trying to figure it out in your head. Write down every topic, skill or path that interests you, then pick one to test.",
      "Clarity comes from action, not from thinking harder. List everything you are curious about, however small or odd. Circle the one that excites you most, or the one you keep coming back to. Then run a tiny experiment: \"For two weeks, I will try X for Y minutes a day.\" When it ends, ask: did it give me energy, what surprised me, do I want more?",
      "Write a curiosity list of ten things and pick one for a two-week experiment."),
  Lesson("r_direction", "Three possible lives",
      "Sketch three different versions of the next five years: your current path, a completely different one, and what you would do if money and opinions did not matter.",
      "Most people only imagine one future, so every choice feels like it is forever. Sketching three makes the stakes feel smaller and shows you options you had not seen. For each life, write what you would do, who you would be around, and how excited, confident and consistent with your values it feels. Look for what appears in more than one. Those are the threads worth testing next.",
      "Sketch your three lives on one page this week."),
  Lesson("r_direction", "Vision and anti-vision",
      "Write two short pictures: an ordinary good day five years from now, and what your life looks like if nothing changes. The second one is often the bigger motivator.",
      "A vision pulls you forward; an anti-vision pushes you away from where you are drifting. Describe an ordinary Tuesday in your best realistic future: where you wake up, what you work on, who you see. Then honestly describe five more years of the same habits. Keep both somewhere you will see them, and let them guide this week’s choices.",
      "Write one paragraph for your vision and one for your anti-vision."),
  Lesson("r_direction", "Goals that actually work",
      "Make goals specific, write them down, split them into dated mini-goals, and plan for obstacles with if-then plans: \"If X happens, I will do Y.\"",
      "A vague wish never tells you what to do next. \"Get fit\" becomes \"train three times a week and run 5 km by June\". Break it into monthly and weekly steps with dates. Then use if-then plans for the things that usually stop you: \"If I get home too tired to train, I will do 15 minutes at home.\" A useful check is wish, outcome, obstacle, plan: what you want, what it gives you, what is in the way, and what you will do about it.",
      "Rewrite one goal as specific and dated, and add one if-then plan for its biggest obstacle."),
  Lesson("r_direction", "One goal at a time",
      "Chasing five big goals at once is why many people stay stuck. Pick the one that, once fixed, makes everything else easier, and give it most of your energy.",
      "Splitting effort five ways means progress on none of them. Ask: which single change would make the others easier? Often it is sleep, health, money or one skill. Some parts of life are glass balls that break if dropped (health, close relationships); others are rubber and can bounce for a while. Keep the glass ones steady and put your focus on the one goal for this season.",
      "Choose your one goal for the next 90 days and write why it comes first."),
  Lesson("r_direction", "Systems over goals",
      "A goal is where you want to end up. A system is what you do every day. \"I want to be successful\" means nothing until it becomes \"my first hour goes to the work that grows my future.\"",
      "Goals set direction, but systems decide results. Turn each goal into a daily or weekly rule you follow whether you feel like it or not. \"Get healthy\" becomes \"walk after dinner, lift twice a week, no sugary drinks.\" A rule is a decision you make once, so you do not have to argue with yourself every day.",
      "Turn one goal into a rule you can follow every day this week."),
  Lesson("r_tools", "Write the problem down",
      "A problem written down clearly is half solved. Writing turns a cloud of worry into something you can break into steps.",
      "When something feels overwhelming, it is usually because it is vague. Write the problem in one or two sentences. Then list what you know, what you do not, and the very next step. This works for decisions, conflicts and stress. Once it is on paper, your mind stops looping on it.",
      "Write your biggest current worry as one clear sentence, plus the next step."),
  Lesson("r_tools", "A few things matter most",
      "A small share of your effort usually creates most of your results. Find the few actions that matter and give them your best hours.",
      "Not every task is equal. Look at last week: which few actions moved things forward, and which just kept you busy? Do the important ones first, when your energy is highest. Cut, shrink or batch the rest. Working smarter often means doing less, on purpose.",
      "List last week’s tasks and circle the two or three that made the most difference."),
  Lesson("r_tools", "Plan for problems, then stop worrying",
      "Things will go wrong sometimes. Instead of worrying about everything, plan for the likely problems once, then let go of what you cannot control.",
      "Constant worry feels like preparation, but it mostly adds stress and clouds decisions. Ask: what are the two or three things most likely to go wrong? What will I do if they happen? Write that down. You cannot control every outcome, but you can control your response, and having a plan frees your mind.",
      "For something coming up, write the two likeliest problems and your plan for each."),
  Lesson("r_tools", "Use what you learn",
      "Knowledge only matters once you apply it. Learning opens doors, but doing something with it is what changes your life.",
      "It is easy to feel productive by reading, watching and saving tips. But information you never use changes nothing. After every lesson, book or video, pick one thing to try within 48 hours. That is also why every lesson in this app ends with \"Try this\".",
      "Pick one idea from this course and act on it within the next 48 hours."),
  Lesson("r_tools", "Own the outcome",
      "Taking responsibility means finding the best way to get the result, not just following instructions or waiting for someone else to fix it.",
      "People who own outcomes are trusted, promoted and relied on. They plan, solve problems and focus on the result. When something is stuck, ask \"what can I do?\" instead of \"whose fault is it?\" This applies at home and with friends too: be the one who makes the plan, follows up and closes the loop.",
      "Pick one thing that is stuck and take the next step yourself today."),
  Lesson("r_tools", "Not every decision is urgent",
      "When a decision can wait, let it. Rushing creates pressure and mistakes. Take time to watch, gather information and think.",
      "Many choices feel urgent only because someone is pushing, or because uncertainty is uncomfortable. Ask: what happens if I decide next week instead? If the answer is \"nothing much\", sleep on it. Use the time to get facts, talk to someone you trust, and notice how each option feels after a day.",
      "For your next non-urgent decision, wait 24 hours before choosing."),
  Lesson("r_tools", "Fewer options, faster choices",
      "Too many options slow you down and make you second-guess. Narrow choices to the few that fit your goals, then pick.",
      "Endless comparing wastes time and energy, whether it is products, plans or paths. Set a limit: three options, a deadline, and a \"good enough\" bar. Reduce daily decisions too: a simple wardrobe, set meals on busy days, a fixed routine. Save your decision energy for what matters.",
      "Pick one recurring decision, like breakfast or workout clothes, and make it automatic."),
  Lesson("r_tools", "Four quarters of a day",
      "Think of each day as four quarters: morning, midday, afternoon and evening. If one goes badly, you do not lose the day; you win the next quarter.",
      "A rough morning often turns into \"today is ruined, I’ll start tomorrow\". Splitting the day breaks that spiral. Each quarter is a fresh start with its own small goal. This also helps with the 5-minute rule: when you are avoiding something, work on it for just five minutes. Starting is usually the hardest part.",
      "Tomorrow, set one small goal for each quarter of the day."),
  Lesson("r_presence", "Habits people notice",
      "Smell good, speak a little slower, look people in the eye, wear clean simple clothes, keep your nails tidy, walk tall without rushing, and greet people warmly.",
      "People form impressions fast, and most of it comes from small, repeatable habits rather than looks. None of these cost much: a clean, simple wardrobe, basic grooming, good posture, an easy smile that is not forced. Slowing your speech and not rushing your movements reads as calm and confident. Do not interrupt, say thank you often, and stop trying to please everyone.",
      "Pick the one habit on this list you do least, and do it every day this week."),
  Lesson("r_presence", "Being easy to be around",
      "Listen more than you talk, praise people when they are not around, be on time, and be easy to work with. These quietly make people trust you.",
      "Being a great listener is one of the fastest ways to become more likeable. Ask questions and remember the answers. Say good things about people behind their backs; it gets back to them and builds trust. Aim to arrive a few minutes early. If you are late, \"thank you for waiting\" lands better than another apology. And never buy things to impress people you do not know.",
      "This week, say something good about someone who is not in the room."),
  Lesson("r_presence", "Nerves around someone you like",
      "Feeling a bit scattered around someone you find attractive is normal. Research has even found that people do worse on simple mental tasks after talking to someone attractive. Plan a little, then relax.",
      "When you want to make a good impression, part of your brain is busy managing how you come across, which leaves less for everything else. So do not rely on being clever in the moment. Plan the easy parts in advance: the place, the time, one or two things to ask about. Then focus outward on her, not on how you are doing. Nerves fade as you get to know each other.",
      "Before your next plan with someone you like, decide the place and two things to ask about."),
  Lesson("r_presence", "Thoughtful gestures",
      "Small, thoughtful moves are attractive: offering two dinner ideas and letting her pick, finding a quieter table, remembering a detail, asking whether she wants help, company or space.",
      "Thoughtfulness shows you were paying attention. Planning ahead while leaving room for her choice feels both confident and caring. Remembering something small she mentioned once, like a favorite snack or a new interest, means more than an expensive gesture. When someone is having a hard time, ask what would help instead of guessing: help, company or some space.",
      "Next time you make a plan, offer two good options and let the other person choose."),
  Lesson("r_presence", "Quiet boundaries",
      "Say no without a long explanation, drop \"just\" from your requests, and do not laugh along with jokes that cross a line. Calm and brief works better than a speech.",
      "\"I can’t make it\" is a full sentence. Every extra reason you give is something to argue with. \"I just wanted to check\" makes a fair request sound like an apology; say \"I wanted to check\". If something is not okay, say so calmly and move on. If someone is disrespectful, you can leave without a scene. People learn how to treat you from what you allow.",
      "The next time you say no this week, keep it to one sentence."),
  Lesson("r_presence", "A life check before your birthday",
      "Once a year, check the boring stuff: account access, your support circle, close friendships, aging essentials, and life admin like insurance and bills.",
      "Could you get back into your accounts if you lost your phone tomorrow? Who would you call for a ride or a rough week? Which friendships feel mutual? Your car, laptop, phone and water heater will not last forever, so plan for them. Keep insurance details, key contacts and bill dates where you can find them fast. A calm life is built on this unglamorous groundwork.",
      "Set up account recovery on your main email and phone this week."),
  // ---------- Repair course (Repair tab) ----------
  Lesson("rp_self", "Start with yourself",
      "You cannot change another person, but changing how you show up changes the whole relationship. Start by owning your part, even if it feels like the smaller part.",
      "Most stuck relationships are two people each waiting for the other to change first. Someone has to go first, and it might as well be you. Owning your part does not mean taking all the blame. It means asking honestly: what do I do that makes this harder? When one person softens, the other usually has less to defend against.",
      "Write down one thing you do that makes conflict worse, and one thing you will do instead."),
  Lesson("rp_self", "Know your triggers",
      "A trigger is a moment that hits harder than the situation deserves. Knowing yours lets you pause instead of reacting on autopilot.",
      "Being ignored, criticized, left out or rushed can land like a much bigger threat when it echoes something painful from the past. Notice what was said or done, what you felt in your body, what you thought it meant, and what you did next. Over a few weeks, patterns show up. Telling your partner calmly (\"when plans change last minute, I tend to panic\") helps them understand you instead of guessing.",
      "Fill in the trigger map on the Repair Test tab for the last time you overreacted."),
  Lesson("rp_self", "Old patterns in new relationships",
      "How you learned to handle closeness growing up often shows up now: chasing when someone pulls away, or pulling away when someone gets close.",
      "Some people get anxious when there is distance and push for reassurance. Others feel crowded by closeness and shut down or need space. When those two meet, the more one chases, the more the other withdraws. Neither style is wrong, but both can be softened. Name your pattern, explain it, and agree on what helps: a short check-in text, or a promise to come back after space.",
      "Ask yourself: when things get tense, do I tend to chase or to pull away?"),
  Lesson("rp_self", "Calm yourself first",
      "You cannot have a good conversation while your body is in fight-or-flight. Learn a few ways to calm down before you talk.",
      "When your heart races and your thoughts speed up, your brain is focused on winning or escaping, not understanding. Slow breathing helps: in for 4, out for 6, for a minute or two. So does a walk, cold water on your face, or writing down what you feel. Calming yourself is not avoiding the issue. It is getting ready to deal with it well.",
      "Practice the 4-in, 6-out breath once today, when you are already calm."),
  Lesson("rp_self", "Needs versus demands",
      "Under most complaints is a need: to feel respected, wanted, safe or included. Say the need, not just the complaint about what they did wrong.",
      "\"You never text me back\" is a complaint. \"I feel more connected when I hear from you during the day\" is a need. The first invites defense; the second invites a solution. Before a hard talk, ask yourself: what do I actually need here, and what is one specific thing that would help?",
      "Take your most common complaint and rewrite it as a need and one request."),
  Lesson("rp_talk", "Start soft",
      "How a hard conversation starts usually decides how it ends. Open calmly, without blame, and with something kind.",
      "A harsh start (\"we need to talk about your attitude\") puts the other person on guard in seconds. A soft start sounds like: \"Can I bring up something that has been on my mind? I want us to feel good about this.\" Describe the situation, not their character, and keep your tone warm even if the topic is serious.",
      "Write the first sentence of a hard conversation you have been putting off, using a soft start."),
  Lesson("rp_talk", "Feeling, need, request",
      "A simple shape for saying hard things: \"When this happened, I felt this. I need this. Would you be willing to do this?\"",
      "This keeps the focus on your experience instead of their faults. Example: \"When the plans changed without a heads-up, I felt unimportant. I need to know what is happening. Could you text me when plans change?\" Keep the request small and specific so it is easy to say yes to.",
      "Use the feeling, need, request shape once this week, even for something small."),
  Lesson("rp_talk", "Pick the right moment",
      "Timing matters. Avoid hard talks when either of you is tired, hungry, rushed, in public or right after a fight. Ask first: \"Is now a good time?\"",
      "The same words land very differently at 11 pm after a long day than on a calm Saturday morning. Ask before you start, and if it is not a good time, agree on when. That way the conversation does not get dodged, just moved. For long-distance couples, schedule it for a call when you both have privacy and time, not over a rushed text.",
      "Next time something needs a real talk, ask \"is now good, or when would be?\""),
  Lesson("rp_talk", "One topic at a time",
      "Stick to the one issue you came to talk about. Bringing up old grievances turns a fixable problem into a fight about everything.",
      "When you add \"and another thing\" or \"you always…\", the other person feels attacked from every side and stops listening. Write down the one thing you want to solve before you start. If other issues come up, note them for another day. Words like \"always\" and \"never\" are almost never true, and they invite an argument about the word instead of the issue.",
      "Before your next hard talk, write down the one topic, and leave out \"always\" and \"never\"."),
  Lesson("rp_talk", "Complain, don’t criticize",
      "A complaint is about a specific action. Criticism is an attack on who someone is. Complaints can be fixed; criticism just hurts.",
      "\"The dishes were left again and I felt like it was all on me\" is a complaint. \"You are so lazy and selfish\" is criticism. Criticism makes people defensive, and defensiveness makes everything harder. Keep it to one event, how it affected you, and what you would like instead.",
      "Catch one criticism before it comes out this week and turn it into a complaint."),
  Lesson("rp_listen", "Reflect back",
      "Before you respond, say back what you heard: \"So you felt left out when I made plans without asking. Did I get that right?\"",
      "People repeat themselves and escalate when they do not feel heard. Reflecting back proves you were listening and gives them a chance to correct you. Keep it short and in your own words. Do not add your side yet; that comes after they say you got it right.",
      "In your next important conversation, reflect back once before you respond."),
  Lesson("rp_listen", "Validate without agreeing",
      "Validating means \"your feelings make sense,\" not \"you are right.\" You can understand someone’s feelings and still see things differently.",
      "Try: \"I can see why that would feel hurtful,\" or \"That makes sense, given how your day went.\" Validation calms things down because the other person no longer has to fight to be understood. Once they feel understood, they are much more open to hearing your side.",
      "Use one validating sentence this week before sharing your own view."),
  Lesson("rp_listen", "Ask before you fix",
      "When someone shares a problem, ask: \"Do you want ideas, or do you just want me to listen?\" Fixing too fast can feel like being dismissed.",
      "Advice given too early can say \"your feelings are a problem to solve quickly.\" Often people want company before solutions. Ask which they want, and respect the answer. If they want to vent, listen, nod, and ask \"what was the hardest part?\"",
      "Next time someone vents to you, ask whether they want ideas or just an ear."),
  Lesson("rp_listen", "Stay curious",
      "Curious questions keep a conversation open: \"What was that like for you?\" \"What worries you most about it?\" \"What would help right now?\"",
      "In conflict, people assume they already know what the other person thinks. Curiosity breaks that. Ask open questions, then really listen to the answer, even if it surprises you. Avoid questions that are really accusations, like \"why would you do that?\"",
      "Ask one genuinely curious question in your next disagreement."),
  Lesson("rp_listen", "Turn toward small bids",
      "People constantly make small bids for attention: a comment, a joke, a sigh, a shared link. Responding to them builds closeness; ignoring them slowly wears it away.",
      "\"Look at that bird,\" \"Rough day,\" or a meme sent at lunch are small invitations to connect. Turning toward means a short, warm response: looking up, asking about it, laughing along. Couples who stay close tend to respond to most of these small moments. It takes seconds and adds up over months.",
      "Today, notice three small bids from someone close to you and respond warmly to each."),
  Lesson("rp_conflict", "Take a break when flooded",
      "When your heart is pounding and you cannot think straight, call a pause: \"I need 20 minutes to calm down, then I want to finish this.\" Then come back.",
      "Once you are flooded, the conversation will only get worse. A break gives both bodies time to settle. The key is to name a time and come back, so the break does not feel like walking out. During the break, do something calming, not rehearsing your arguments. At least 20 minutes usually helps.",
      "Agree with your partner on a break signal and how long a break lasts."),
  Lesson("rp_conflict", "Four habits that hurt",
      "Criticism, contempt, defensiveness and shutting down damage relationships most. Each has a better alternative.",
      "Criticism (attacking character) becomes a gentle complaint. Contempt (mocking, eye-rolling, sarcasm) becomes appreciation and respect. Defensiveness (excuses, counter-attacks) becomes taking responsibility for your part, even a small one. Shutting down (going silent, walling off) becomes taking a break and coming back. Contempt is the most harmful of the four, so watch for it first.",
      "Notice which of the four you fall into most, and practice its alternative this week."),
  Lesson("rp_conflict", "Repair during the argument",
      "A repair attempt is anything that stops a fight from spiraling: \"Okay, that came out wrong,\" a bit of humor, or \"Can we start over?\"",
      "Every couple argues. What separates good relationships is that repair attempts are made, and accepted. Try: \"I’m getting defensive, give me a second,\" \"You’re right about that part,\" or \"I love you, I just want to sort this out.\" When your partner offers one, take it, even if it is clumsy.",
      "Pick two repair phrases from the Steps tab that feel natural to you."),
  Lesson("rp_conflict", "The need under the issue",
      "Most fights are not really about the dishes, the text or the plan. They are about a deeper need, like feeling respected, valued or safe.",
      "If the same argument keeps coming back, ask: what does this mean to each of us? One partner may hear \"you do not care about my time,\" the other \"you do not trust me.\" Once you talk about the meaning, the practical fix usually gets much easier.",
      "Think of your most repeated argument and write down what it means to you underneath."),
  Lesson("rp_conflict", "Solvable and lasting problems",
      "Some problems can be solved. Others are lasting differences in personality or values. Those need ongoing understanding and compromise, not one big fix.",
      "Who does the dishes is solvable. One of you being tidy and the other relaxed about mess may never fully change. For lasting differences, the goal is to talk about them with humor and kindness, find small compromises, and stop treating them as proof something is wrong. Every relationship has a few of these.",
      "Name one lasting difference between you, and one small compromise you could both live with."),
  Lesson("rp_trust", "How trust breaks",
      "Trust breaks in big ways, like lying or cheating, and in small ways, like broken promises, hidden things and not being there when it counted.",
      "Small breaks add up quietly: being late again, saying you will call and not calling, minimizing someone’s feelings. Big breaks shatter the sense of safety all at once. Both are repaired the same way: honesty about what happened, a real apology, and consistent behavior over time.",
      "Think of one small way trust may have slipped, and how you could rebuild it this week."),
  Lesson("rp_trust", "A real apology",
      "A real apology names what you did, acknowledges how it hurt, takes responsibility without excuses, and says what you will do differently.",
      "\"I’m sorry you feel that way\" is not an apology. Neither is \"I’m sorry, but…\". Try: \"I lied about where I was. I can see it made you feel foolish and unsafe. That was my choice and my fault. From now on, I will tell you the truth even when it is awkward.\" Then let them respond. Do not demand forgiveness on your timeline.",
      "Practice writing a real apology for something you regret, even if you never send it."),
  Lesson("rp_trust", "Consistency over time",
      "Trust is rebuilt by keeping small promises, again and again, for longer than feels fair. Words start it; behavior finishes it.",
      "After a breach, the hurt person is watching for whether things are really different. Be where you say you will be, do what you say you will do, and be open without being asked. Expect setbacks and questions to come up again. Patience is part of the repair.",
      "Make one small, specific promise this week, and keep it exactly."),
  Lesson("rp_trust", "If you are the one who was hurt",
      "You are allowed to ask questions, take time and set conditions. Healing is not a straight line, and forgiveness is a choice, not a deadline.",
      "Say what you need to feel safe again: openness, check-ins, time, or answers to specific questions. Notice whether their actions match their words over weeks, not days. You also get to decide, eventually, whether the relationship can work. Both choices are valid.",
      "Write down the three things you would need to see to trust again."),
  Lesson("rp_trust", "When to get outside help",
      "If the same hurt keeps repeating or you cannot talk without fighting, a couples counselor can help. If you feel afraid, controlled or unsafe, focus on your safety first.",
      "Counseling is not a last resort or a sign of failure; it is a skill coach for the relationship. Repair work assumes both people are safe. Threats, intimidation, controlling money or contacts, or any physical harm are not communication problems. In that case, reach out to someone you trust or a domestic violence hotline, and make a safety plan.",
      "Decide what would make you reach out for help, so the decision is already made."),
  Lesson("rp_reconnect", "Daily rituals",
      "Small daily rituals keep you close: a real hello and goodbye, a short check-in about each other’s day, and a few minutes without phones.",
      "Closeness fades not from big fights but from lots of ordinary days of passing like roommates. Make greetings count: put the phone down, hug, ask one real question. A daily 10-minute check-in (\"what was the best and hardest part of your day?\") keeps you up to date with each other’s inner world.",
      "Start one daily ritual this week and keep it for seven days."),
  Lesson("rp_reconnect", "Appreciation out loud",
      "Say what you appreciate, often and specifically. Healthy couples share far more positive moments than negative ones.",
      "When things are tense, it is easy to notice only what is wrong. Appreciation balances that. Be specific: \"Thanks for handling the car today, that took a lot off my mind\" lands better than \"thanks for everything.\" Aim for several small positive moments for every negative one.",
      "Tell someone close to you one specific thing you appreciate about them today."),
  Lesson("rp_reconnect", "A weekly check-in",
      "Once a week, sit down for 20 minutes: what went well, anything that hurt, what each of you needs this week, and something to look forward to.",
      "A regular check-in catches small problems before they grow, and it gives hard topics a safe, expected place. Start and end with appreciation. Keep it short, and use the relationship check on the Test tab to track how you are doing week to week.",
      "Schedule your first weekly check-in and run it using the plan on the Reconnect tab."),
  Lesson("rp_reconnect", "New things together",
      "Doing new things together brings back the spark that routine wears down: a new place, a class, a challenge, a trip.",
      "Novelty releases the same kind of excitement you felt early on, and it gives you new stories to share. It does not need to be expensive: a new hiking trail, cooking a dish neither of you has made, or a game you have never played. Take turns choosing, and say yes to the other person’s ideas.",
      "Plan one new thing to do together in the next two weeks."),
  Lesson("rp_reconnect", "Closeness at a distance",
      "Long-distance relationships need structure: scheduled calls, shared activities, honest updates and something to count down to.",
      "Without daily contact, small misunderstandings grow fast, and texts are easy to misread. Schedule calls you both protect, watch something together, play a game online, send something physical in the mail, and keep a date for the next visit. Talk openly about the hard parts, like loneliness or jealousy, before they turn into fights.",
      "If you are apart, set up one shared activity you can do together this week."),
  // ---------- Speak course (Speak tab) ----------
  Lesson("sp_voice", "Slow down",
      "Most unclear speech is just fast speech. Slow down about 20 percent. It will feel slow to you and sound calm and confident to everyone else.",
      "When you rush, words blur, endings disappear and listeners work harder to keep up. Nerves make almost everyone speed up. A comfortable conversational pace is roughly 130 to 160 words per minute. An easy test: read a paragraph aloud while timing yourself, then read it again a little slower, landing every word. Record both and listen back.",
      "Read one paragraph aloud twice today: once normally, once 20 percent slower."),
  Lesson("sp_voice", "Pause instead of filling",
      "A short pause sounds thoughtful. \"Um\", \"like\" and \"you know\" sound unsure. When you need a moment, close your mouth and pause.",
      "Fillers are the sound of your brain searching while your mouth keeps running. Everyone uses some; too many make you sound less certain than you are. The fix is not to fight every \"um\", but to get comfortable with silence. Pause at the end of a sentence, before an important point, and whenever you need to think. One to two seconds feels long to you and normal to the listener.",
      "Do a one-minute talk on the Talk tab and count your fillers."),
  Lesson("sp_voice", "Finish your words",
      "Open your mouth a little more and land the ends of words, especially t, d, k and g. Mumbling usually comes from a lazy jaw and swallowed endings.",
      "Clear speech is mostly crisp consonants. \"Gonna\", \"wanna\" and dropped endings are fine with friends, but they blur in meetings, on calls and in noisy rooms. Exaggerate for practice: read aloud with big mouth movements, then bring it back to normal. What remains is clearer speech. Tongue twisters and the pen drill in Drills train exactly this.",
      "Do two tongue twisters slowly, landing every consonant, then speed up."),
  Lesson("sp_voice", "Breathe low",
      "Breathe into your belly, not your chest, and speak on the out-breath. A supported voice is steadier, fuller and carries without shouting.",
      "Shallow chest breathing makes a voice thin and shaky, especially when nervous. Put a hand on your stomach and breathe so the hand moves, not your shoulders. Take a breath before you start a sentence, not halfway through it, and let your voice ride the air out. This also calms nerves.",
      "Practice five slow belly breaths before your next call or conversation."),
  Lesson("sp_voice", "End statements down",
      "Let your voice drop at the end of a statement. Rising at the end makes statements sound like questions and makes you sound unsure.",
      "\"I think we should go with the second option?\" sounds like you are asking permission. Said with a downward ending, it sounds like a decision. Save the rise for real questions. Also vary your pitch and volume within sentences; a flat monotone loses people even when the words are good. Stress the one word that matters most in each sentence.",
      "Record yourself saying three statements and check that each ends with a downward tone."),
  Lesson("sp_think", "Know your point first",
      "Before you speak, know the one sentence you want people to remember. If you cannot say it in one sentence, you are not ready to say it in ten.",
      "Rambling usually is not a speaking problem; it is a thinking problem. People talk their way toward a point they have not found yet. Before a meeting, call or hard conversation, write your point in one sentence. Then everything you say either supports that point or gets cut.",
      "Before your next important conversation, write your main point in one sentence."),
  Lesson("sp_think", "Point, reason, example, point",
      "A simple shape for almost any answer: state your point, give the reason, give an example, then restate the point.",
      "Example: \"We should leave early (point). Traffic gets bad after four (reason). Last time we left at 4:30 it took two hours (example). So let’s go by three (point).\" This structure keeps you from wandering, and it gives listeners the conclusion first, then the support. It works for interviews, meetings, opinions and even texts.",
      "Answer one question today using point, reason, example, point."),
  Lesson("sp_think", "Lead with the bottom line",
      "Say the conclusion first, then the background. People listen better once they know where you are going.",
      "Many people tell things in the order they happened, saving the point for the end. Listeners get lost or tune out before it arrives. Start with what you need them to know or do: \"I’m going to be 20 minutes late; the train broke down.\" Then add only as much detail as they need.",
      "In your next update or message, put the conclusion in the first sentence."),
  Lesson("sp_think", "Groups of three",
      "Organize what you say into two or three parts. Three points are easy to follow and remember; seven are not.",
      "Listeners cannot scroll back. If you say \"there are three reasons\", they know where they are and how much is left. Number your points out loud: first, second, finally. If you have more than three, you probably have not decided which matter most.",
      "Next time you explain a decision, give exactly three reasons and number them."),
  Lesson("sp_think", "Explain it simply",
      "Explain things as if to a smart friend outside your field: plain words, one idea at a time, and a concrete example or comparison.",
      "Jargon and abstract words make listeners do translation work. Concrete examples do the opposite. \"Latency\" becomes \"the delay between clicking and seeing something happen\". A good comparison (\"it works like a library card\") makes a new idea click instantly. Check understanding by asking them to say it back, not \"does that make sense?\"",
      "Explain something from your work or hobby to someone outside it, using one comparison."),
  Lesson("sp_pressure", "Pause before you answer",
      "When asked a question, take a breath and a second or two before answering. It looks confident and gives your brain time to find the point.",
      "The urge to answer instantly leads to rambling and filler. A short pause reads as thoughtful, not slow. If you need longer, buy time honestly: \"Good question, let me think for a second,\" or repeat the question back in your own words. Then answer with your point first.",
      "Next time someone asks you a question, pause and breathe before you answer."),
  Lesson("sp_pressure", "What, so what, now what",
      "For answers on the spot: what happened or what the situation is, so what (why it matters), and now what (what should happen next).",
      "Impromptu speaking is easier with a ready-made shape. \"What: sales dropped last month. So what: we will miss the quarter target. Now what: I suggest we focus on returning customers.\" Other quick shapes: past, present, future; or problem, solution, benefit. Pick one and the words follow.",
      "Use the Talk tab for a one-minute talk with the what, so what, now what structure."),
  Lesson("sp_pressure", "Nerves are energy",
      "A racing heart before speaking is the same body response as excitement. Breathe slowly, tell yourself \"I’m excited\", and know your first sentence cold.",
      "Trying to force yourself calm rarely works. Calling the feeling excitement often helps more, because the body is already in that state. Slow breathing (in for 4, out for 6) lowers the edge. The first 30 seconds are the hardest, so prepare your opening line word for word. Once you are moving, nerves usually fade.",
      "Before your next nerve-racking moment, write and practice your first sentence."),
  Lesson("sp_pressure", "Holding your own in groups",
      "In group talk, jump in at natural pauses, keep it short, and connect to what was just said. If interrupted, calmly say \"I’d like to finish this thought.\"",
      "Waiting for a perfect gap means you never speak. Lean in slightly, start with a connector (\"Building on that…\", \"One thing to add…\"), and make one clear point. Short contributions are listened to more than long ones. If someone talks over you, keep your voice steady and finish, or come back to it: \"Going back to what I was saying…\"",
      "In your next group conversation, add one short point using a connector."),
  Lesson("sp_pressure", "When you don’t know or lose your place",
      "Saying \"I don’t know, but I’ll find out\" sounds more credible than bluffing. If you lose your place, pause, summarize what you just said, and carry on.",
      "Bluffing is usually obvious and costs trust. An honest \"I’m not sure; here’s what I do know\" keeps it. Losing your train of thought happens to everyone. The audience rarely notices if you stay calm. Pause, breathe, repeat your last point in one sentence, and the next thought usually comes back.",
      "Practice saying \"I don’t know yet, but here’s what I do know\" out loud once."),
  Lesson("sp_words", "Precise beats impressive",
      "The goal is the exact word, not the biggest one. \"The meeting ran long\" beats \"the meeting was extremely protracted.\"",
      "Big words used to impress usually make speech harder to follow, and a misused word costs credibility. Precision means saying exactly what you mean: not \"good\", but \"reliable\", \"generous\" or \"fast\", depending on what you mean. Use the Words tab to collect words you would actually say.",
      "Replace one vague word, like \"good\" or \"thing\", with a precise one in three conversations today."),
  Lesson("sp_words", "Let verbs do the work",
      "Strong verbs make speech vivid and short. \"She explained the plan\" beats \"she did an explanation of the plan.\"",
      "Weak speech hides action in nouns and helper verbs: \"make a decision\", \"have a discussion\", \"give consideration to\". Turn them back into verbs: decide, discuss, consider. Swap generic verbs for specific ones: not \"went\", but walked, drove, rushed; not \"said\", but asked, argued, admitted.",
      "Notice three \"make a / have a / give a\" phrases today and turn each into one verb."),
  Lesson("sp_words", "Cut the hedges",
      "Words like \"just\", \"kind of\", \"sort of\", \"maybe\" and \"I think\" soften everything. Use them on purpose, not by habit.",
      "\"I just kind of think maybe we could…\" buries a good idea under four apologies. Hedges are useful when you are genuinely unsure, or being kind. As a habit, they make you sound unsure of everything. Try saying the sentence without them: \"We could…\" Often it is clearer and still polite.",
      "Record a short voice note and count your \"just\" and \"kind of\"."),
  Lesson("sp_words", "Learn words so they stick",
      "Learn new words from what you read and hear, not lists alone. Write the word, its meaning and a sentence of your own, then use it three times that week.",
      "Words stick when they are connected to context and use. Reading widely, including fiction and long articles, is the biggest vocabulary builder. When you hit a word you half-know, look it up, write your own example, and use it in conversation or writing. Saying it out loud matters: passive words you never use stay out of reach under pressure.",
      "Take today’s word on the Words tab, write your own sentence, and use it once."),
  Lesson("sp_words", "Specific beats general",
      "Concrete details make people see what you mean. \"Traffic was bad\" is forgettable; \"it took 50 minutes to go four miles\" is not.",
      "Numbers, names, places and small sensory details make speech clear and memorable. When you catch yourself using \"stuff\", \"things\", \"a lot\" or \"really\", ask: what exactly? How much? Which one? One specific example beats three general claims.",
      "Tell one story today with a specific number, name or detail in it."),
  // ---------- People: doubts module ----------
  Lesson("doubts", "Identity before scripts",
      "Memorized lines fall apart the moment a conversation goes off-script. What lasts is who you are: your habits, your standards and how you see yourself. Work on that, and the words take care of themselves.",
      "Scripts feel safe because they promise control. But people respond to the person behind the words: how steady you are, whether you listen, whether you seem to have a life you enjoy. Confidence grows from evidence, like keeping promises to yourself, taking care of your body and showing up to things you said you would. Use openers and structures as training wheels, not a personality. The goal is to need them less every month.",
      "Write down three things you do every week that make you someone worth knowing. If the list is short, add one this week."),
  Lesson("doubts", "\"I’m too old\" or \"I’m not tall enough\"",
      "Age and height matter less than people fear, and far less than how you carry them. Plenty of people prefer someone settled, steady and comfortable in their own skin.",
      "Fixed traits are the easiest excuse because you cannot change them, so they let you off the hook. Some people will rule you out, and that is fine; you only need the right few. What you can change counts more: health, grooming, posture, humor, direction, and a social life that puts you around people your age. Older often means calmer, more stable and better at listening, which many people find attractive.",
      "List the traits you worry about, then next to each write one thing you can control that matters more."),
  Lesson("doubts", "\"I don’t have time\"",
      "A social life does not need hours a day. One weekly regular, one invitation a week and a few minutes of follow-up adds up fast, even for busy people.",
      "Being busy is real, but \"no time\" usually means \"not a priority yet\". Start by attaching social time to things you already do: train with a group, eat lunch with someone, join one recurring activity. Batch small things: send follow-up texts on the walk home. Ten focused minutes and one fixed weekly event beat waiting for a free month that never comes.",
      "Pick one weekly activity you already do and find a way to do it with other people."),
  Lesson("doubts", "\"I’ve tried before and nothing worked\"",
      "Most attempts fail because they were short, inconsistent or built on tricks. Real change takes months of steady effort, and you only see it when you track it.",
      "If you tried a few weeks of going out, a dating app or a course full of lines, it makes sense that it did not stick. Those approaches skip the slow part: becoming known in a few places and building trust. This time, measure effort, not outcomes: the weekly scorecard and self-checks show progress long before results arrive. Expect a slow start. Most of the payoff comes after month two.",
      "Take the Social life self-check on the Test tab now, and set a reminder to retake it in four weeks."),
  Lesson("doubts", "\"Women only care about money\"",
      "Some people do care mostly about money, and they are not the ones you want. Many more care about kindness, stability, effort and how you treat them.",
      "Beliefs like this protect us from rejection, but they also shape who we notice and how we act. If you expect to be judged on money, you may show up guarded or try to impress with spending, which attracts exactly the wrong people. Financial stability does matter to many people as a sign of reliability, not wealth. Look for people who light up about the same things you do, and let your character do the work.",
      "Think of three couples you know. Write down what actually seems to hold them together."),
  Lesson("doubts", "\"I’m not interesting enough\"",
      "Interesting people are usually interested people. Curiosity, a couple of things you are building or learning, and good questions make you interesting fast.",
      "You do not need a dramatic life story. You need something you care about, like a project, a skill or a goal, and the ability to talk about it with some energy. Even more important is making the other person feel interesting: ask, follow up and remember details. If your life feels flat, that is useful information. Add one new thing to learn or build this month, and you will have something real to share.",
      "Start one small project or skill this week that you would enjoy talking about."),
  // ---------- Repair: conflict to connection ----------
  Lesson("rp_connect", "The chase-and-retreat cycle",
      "In many couples, one person pushes harder when things get tense while the other goes quiet or leaves. Each reaction makes the other worse, and the cycle becomes the enemy, not your partner.",
      "The pursuer usually fears being ignored or not mattering, so they push for a response. The withdrawer usually fears failing or being attacked, so they shut down to keep things from getting worse. Each person’s move triggers the other’s fear: the more one pushes, the more the other retreats, and the more they retreat, the harder the first pushes. Naming the cycle together (\"we’re doing the loop again\") turns it into a shared problem. Pursuers can slow down and soften; withdrawers can stay or promise a specific time to come back.",
      "Fill in the cycle map on the Steps tab, ideally with the other person."),
  Lesson("rp_connect", "The fight is about the bond",
      "Under most arguments about dishes, money or texts is a deeper question: \"Are you there for me?\" or \"Do I matter to you?\" Answer that question first, and the topic gets easier.",
      "When people feel disconnected, small issues turn into big fights because the real worry is not being heard. Before solving anything, reconnect: a hug, sitting side by side, saying \"I’m on your side and I want to sort this out.\" Then tackle the practical issue. Trying to fix a problem while you feel far apart usually turns into a contest.",
      "Before your next hard talk, do the \"Connect first\" steps on the Steps tab."),
  Lesson("rp_connect", "The first three minutes",
      "How a conflict starts usually predicts how it ends. A harsh start almost always leads to a bad finish; a soft one gives you a real chance.",
      "If the first few minutes open with blame, sarcasm or \"you always\", the conversation rarely recovers, no matter how much you say later. If it starts badly, do not push through. Restart: \"That came out harsher than I meant. Can I start over?\" A second, softer start is almost always better than an hour of arguing about the first one.",
      "Agree with the other person that either of you can call a \"restart\" at any time."),
  Lesson("rp_connect", "Some conflict is healthy",
      "Disagreeing is normal and often useful. Couples who believe arguing should never happen tend to bottle things up, which leads to bigger blow-ups later.",
      "Conflict is how two different people learn what matters to each other. Avoiding every disagreement does not make it go away; resentment grows quietly instead. The goal is not to stop disagreeing but to disagree well: calmly, about one thing, with respect and repair. Different couples have different conflict styles, from talking everything out to letting some things go. What matters most is that both people feel heard and that good moments far outnumber the bad.",
      "Take the Conflict style check on the Test tab and compare your answers with the other person’s."),
  Lesson("rp_connect", "How much does it matter?",
      "For everyday disagreements, each person rates how much it matters to them from 1 to 10. Whoever cares more usually gets their way, and you take turns on ties.",
      "Many arguments are about things one person barely cares about. Rating importance out loud ends those quickly and fairly. If one says 8 and the other says 3, the 8 wins this time, with no score-keeping. If both say high numbers, it is a real issue: slow down and use the 8 steps. This works for small choices, not for values, safety or big decisions.",
      "Try the matter meter on the Steps tab the next time you disagree about something small."),
  // ---------- Repair: steady, not pressuring ----------
  Lesson("rp_steady", "Why pressure backfires",
      "When someone pulls back, more texts, explaining and pleading feel like pressure to them, even when you mean it as love. Pressure confirms the worry that made them pull back.",
      "A person who has gone distant is usually protecting themselves: from another fight, from being hurt again, or from feeling responsible for your feelings. Every extra message asks them for something, a reply, reassurance or a decision. The harder you push, the more they need to guard. Easing off is not giving up. It removes the thing they are bracing against, so there is room for them to come toward you if they choose.",
      "Count how many messages you sent them this week that asked for something. Aim to halve it."),
  Lesson("rp_steady", "Settle yourself first",
      "You cannot help someone else feel calm while you are flooded. Your own calm is the one thing you fully control, and people pick up on it before you say a word.",
      "Anxiety shows up in your voice, your pace, how often you check your phone and how you react to small things. Slow breathing with a longer out-breath (in for 4, out for 6) tells your body it is safe, and a calmer body makes calmer choices. If your heart is racing, wait at least 20 minutes before any important talk or message. Practice when you are already calm, so it works when you are not.",
      "Do the 2-minute settle on the Steady tab once today, even if you feel fine."),
  Lesson("rp_steady", "Be predictable",
      "Feeling safe with someone comes from consistency: same mood, same follow-through, no surprises. Small promises kept every day matter more than one big gesture.",
      "When trust is low, people watch what you do far more than what you say. Being on time, doing the thing you mentioned, keeping your temper steady and not swinging between intense and cold all tell them you are reliable. Grand gestures can feel like pressure or a bid for credit. Steady, boring reliability over weeks is what actually changes how someone feels around you.",
      "Add three small promises to the say/do tracker and keep all three this week."),
  Lesson("rp_steady", "Own it, then stop talking",
      "A short, clear ownership lands better than a long explanation. Say what you did and that it was on you, then let your actions do the rest.",
      "Long explanations, however honest, usually sound like defending yourself or asking to be understood. Repeated apologies can make the other person feel they now have to comfort you. Try one or two sentences: \"I was short with you last night. That was on me, and I’m working on it.\" Then stop. If they want to talk more, listen more than you speak.",
      "Write out your next apology, then cut it to two sentences."),
  Lesson("rp_steady", "Kindness with no strings",
      "Small, low-key kindness helps only when it asks for nothing back. If you are secretly waiting for a reaction, it is a transaction, and people feel that.",
      "Making their coffee, handling a chore, or noticing something they did well can soften things over time. It stops helping when it comes with a hidden bill: watching for a thank-you, mentioning it later, or getting hurt when it goes unnoticed. Do it because it is who you want to be. If a kind act would feel intrusive right now, skip it; respecting space is a kindness too.",
      "Do one small helpful thing today and tell no one."),
  Lesson("rp_steady", "Their pace, not yours",
      "You can be ready to fix things today, and they may not be ready for weeks. Pushing your timeline on them tells them their feelings do not count.",
      "Readiness cannot be argued into someone. Say once, calmly, that you are open to talking whenever they are ready, and then mean it. Waiting is easier if you are busy with your own life: friends, work, health and things you enjoy. Waiting well does not mean waiting forever; you are allowed to decide what you need too. But for now, let them set the speed.",
      "Send or say one sentence: \"I’m ready to talk whenever you are, no rush.\" Then don’t bring it up again this week."),
  // ---------- Repair: space, endings and letting go ----------
  Lesson("rp_letgo", "Space is an answer for now",
      "When someone asks for space, giving it fully is the most respectful thing you can do. One calm message that you will respect it, then quiet.",
      "Checking in \"just to see how you are\" every day is not space. Neither is posting things meant for them to see. Space means they get to feel what they feel without managing you. It can be uncomfortable not knowing how long it will last. Use the time to steady yourself and build your own life, not to plan your next move.",
      "If someone has asked you for space, mute their accounts today so you stop checking."),
  Lesson("rp_letgo", "\"It’s over\" means it’s over",
      "You can say once what you would change and that you care. After that, a clear no is an answer. Pursuing someone after they have said it is over is pressure, not romance.",
      "Stories and ads sell the idea that persistence wins people back. In real life, ignoring a clear no tends to confirm that leaving was right, and repeated contact after being told to stop can become harassment. Accepting it does not mean you agree or that it does not hurt. It means you respect them as someone who makes their own choices. If anything ever changes, it will be because they reached out.",
      "If someone has ended things with you, write down what you would want to say, then don’t send it."),
  Lesson("rp_letgo", "If they are with someone new",
      "Step back fully. Competing, checking up or trying to win them back while they are with someone else hurts everyone, you included.",
      "It is natural to want to fight for them. But a person in a new relationship has made a choice, and the respectful response is to let them live it. Keeping tabs keeps the wound open. Put your energy into your own recovery and your own future. Whatever happens later, you will be better off for having handled it with dignity.",
      "Remove one thing that keeps you checking on them, like an app, a saved photo or a mutual you only follow to watch them."),
  Lesson("rp_letgo", "Your mood is yours",
      "If your whole day depends on whether they replied, you have handed them the controls. Getting your mood back is the real goal, whatever they decide.",
      "Hanging your happiness on someone else’s response makes you anxious and needy, which is exactly what pushes people further away. Build a life you would want even if they never came back: friends, health, work you care about, things that are fun. That is not a strategy to look attractive. It is how you stay okay either way.",
      "Plan two things this week that have nothing to do with them, and do them."),
  Lesson("rp_letgo", "No method controls another person",
      "Be wary of anything that promises to make someone feel a certain way about you. You can change yourself. You cannot switch someone else’s feelings back on.",
      "Programs that guarantee to get someone back, with countdown timers, \"before it’s too late\" warnings and dramatic testimonials, are selling hope to people in pain. The useful parts, like staying calm, owning your part, being reliable and listening, are not secrets, and they are already in this course. Do them because they make you a better partner and person, not as a lever on someone else.",
      "If you have been looking at paid \"get them back\" programs, close the tab and do today’s steady practice instead."),
  Lesson("rp_letgo", "Grieve, then move forward",
      "Losing a relationship hurts, and the pain is normal. Let yourself feel it, lean on people, and keep what you learned.",
      "Grief comes in waves: sadness, anger, bargaining, and good days that surprise you. You do not need to rush it or fix it. Talk to friends, keep your basics like sleep, food and movement, and write down what you would do differently next time. If the sadness stops you functioning for weeks, talk to a doctor or counselor. The steadier person you are becoming is yours to keep.",
      "Write three things you learned from this relationship that you will carry into the next one."),
  // ---------- People: pace and investment ----------
  Lesson("pace", "Match their effort early",
      "Early on, give about as much as you get back. If you are writing paragraphs and getting one-word replies, ease off and let them meet you halfway.",
      "Out-investing someone at the start rarely makes them like you more. It mostly tells them you have decided before they have. Matching effort is not a game of keeping score; it is letting interest grow on both sides at a similar pace. If they send a long, curious message, answer in kind. If they send short replies for days, shorten yours and see whether they step up. Mutual interest looks balanced. One person carrying everything is information.",
      "Look at your last ten messages with someone you like. Who is asking more questions? Adjust so it is roughly even."),
  Lesson("pace", "Ten things to stop doing when you like someone",
      "Most early mistakes come from anxiety, not from a lack of charm. Notice which of these you do, and drop one at a time.",
      "1. Turning every chat into an interview. 2. Pretending you don't care. 3. Making them your whole routine. 4. Changing your opinions to match theirs. 5. Taking basic politeness as interest. 6. Testing them by making them jealous. 7. Apologizing for everything. 8. Falling for the version of them in your head. 9. Treating one great night as a promise. 10. Hiding every real feeling behind a joke. Each one either adds pressure or hides who you are. Interest grows when you are relaxed, honest and still living your own life.",
      "Pick the one you do most and catch yourself doing it once this week."),
  Lesson("pace", "Sign lists and the chase myth",
      "Interest shows up as effort: they start conversations, remember what you said, make time and follow through on plans. One sign on its own means little.",
      "Lists of \"secret signs\" (pupils, feet pointing, hair touching) are mostly noise. What holds up is a pattern of effort over a few weeks: they reach out sometimes, ask about your life, remember details, suggest or accept plans and actually show up. Friendly people can do some of this with everyone, so look for the pattern, not one moment. Also drop the myth that pulling away means they want to be chased. Usually it means less interest, or a busy life. When you are unsure, the honest move is to ask them out clearly and let the answer settle it.",
      "Think of someone you are unsure about. List what they actually do, not what you hope. Then decide whether to ask or move on."),
  Lesson("pace", "Reply pace and the one follow-up rule",
      "Roughly match how fast and how much they reply. If they go quiet, send one friendly follow-up at most, then wait.",
      "You do not need to time your replies or play games. Reply when it suits you, at a pace close to theirs. If you are always answering in seconds and they take a day, slow down a little, not as a tactic but so the conversation stays balanced. End chats while they are still warm instead of dragging them out. If a conversation stalls, one light follow-up a few days later is fine. More than that is chasing. Silence after a follow-up is an answer you can respect.",
      "If you have a stalled chat, send one easy follow-up, then put it out of your mind for a week."),
  Lesson("pace", "Protest behavior backfires",
      "Going cold, picking a fight or making someone jealous to see if they chase you usually pushes them further away. Say the need instead.",
      "When we feel insecure, it is tempting to act out the feeling: ignore their texts, post something to provoke them, threaten to leave. It is a protest against feeling unimportant, and it almost always backfires because the other person sees the behavior, not the hurt underneath. The adult version is plain and calm: \"I've felt a bit distant from you this week. Can we plan a night together?\" It feels more exposed, and it works far better.",
      "Next time you feel the urge to go cold on someone, write the actual need in one sentence and say that instead."),
  Lesson("pace", "Liking someone vs learning them",
      "Liking is a feeling. Learning someone is behavior: they remember what matters to you, adapt when something hurts you and notice your moods.",
      "Plenty of people like you in the moment. The ones who are serious take the time to learn you: they remember the small thing you mentioned, ask follow-up questions days later, change how they act when you tell them something bothered you, and notice when you are off. Do the same in return. Being learned is one of the strongest feelings of being cared for, and it is available to anyone who pays attention.",
      "Write down three things the person you like has told you about themselves. Bring one up naturally this week."),
  Lesson("pace", "Green flags worth waiting for",
      "Know what a good match looks like so you stop settling for scraps: you feel safe, heard and chosen, and you never have to beg for respect.",
      "A healthy partner talks things through instead of shutting down, follows through on what they say, respects you when you disagree, makes you a priority without being asked, and is kind to people who can do nothing for them. You feel calm around them, not anxious. Being clear about this is not being picky; it saves years. If someone keeps you guessing, that is not chemistry, it is uncertainty.",
      "Write your five most important green flags. Check your current or last relationship against them honestly."),
  Lesson("bounds", "Nice-guy habits that backfire",
      "Doing favors in the hope of being liked, hiding what you want and agreeing to avoid friction all build quiet resentment and make you hard to know.",
      "The trap is a hidden deal: I'll be helpful and agreeable, and in return you'll like me, choose me or owe me. The other person never agreed to that deal, so you end up resentful and they end up confused. Real kindness has no hidden bill. Say what you want directly, disagree out loud when you disagree, and give because you want to, not to earn something. People trust someone whose yes means yes because his no is real too.",
      "Notice one favor you're doing to be liked. Either do it freely or don't do it."),
  // ---------- Repair: feeling safe together ----------
  Lesson("rp_safe", "What makes a partner feel unsafe (part 1)",
      "Three common patterns quietly erode safety: letting your emotions spill over, pretending you're fine when you're not, and brushing off their feelings.",
      "1. Unmanaged emotions: when anger or anxiety takes over, your partner ends up managing you. If you feel it building, name it and ask for a pause. 2. Pretending you're fine: people can tell, and it leaves them guessing and anxious. Say \"I'm upset, I need a bit of time, then I'll talk.\" 3. Invalidating: \"you're overreacting\" makes them feel alone. You can disagree with their view and still say \"that sounds really hard.\"",
      "Next time your partner shares a feeling, respond to the feeling before the facts."),
  Lesson("rp_safe", "What makes a partner feel unsafe (part 2)",
      "Three more: taking their feelings as an attack, agreeing just to keep the peace, and always leaving them to lead.",
      "4. Taking it personally: when they are upset, even about you, getting defensive or ashamed makes them feel they can't be real with you. Stay curious. 5. Agreeing when you don't mean it: changing your mind to keep them happy feels fake and slowly breaks trust. Say what you think, kindly. 6. Always making them lead: avoiding decisions and responsibility forces them to carry everything. Take the lead sometimes: make the plan, handle the problem, start the hard talk. Most of these patterns come from how we grew up, which makes them understandable, not permanent.",
      "Take the lead on one thing this week that your partner usually handles."),
  Lesson("rp_safe", "Four rules worth agreeing on",
      "Talk when it's uncomfortable, stay loyal in words and actions, don't use the past as ammunition, and agree what stays between you.",
      "Most couples never say their ground rules out loud, so they find out by breaking them. Try these four: we talk about problems even when it's awkward, instead of letting them grow; we're loyal in public and in private, including how we talk about each other; once something is resolved, we don't throw it back in a later fight; and we agree what stays private, instead of sharing every argument with friends. Write your own versions together.",
      "Ask your partner which of these matters most to them, and why."),
  Lesson("rp_safe", "Spotting emotional blackmail",
      "Emotional blackmail uses fear, obligation or guilt to get its way. It comes in four styles: punishing, self-punishing, suffering and dangling rewards.",
      "The punisher threatens a consequence: \"If you go, don't bother coming back.\" The self-punisher threatens to harm themselves. The sufferer makes you responsible for their misery: \"After everything I've done, I guess I don't matter.\" The tantalizer dangles a reward that never quite arrives: \"If you do this, things will finally be good.\" Everyone slips into guilt-tripping now and then. It becomes blackmail when it is a pattern of pressure to override your choices. You may notice yourself using one of these styles too.",
      "Think about a recent time you felt pushed into a yes. Which style was it, if any?"),
  Lesson("rp_safe", "Answering emotional blackmail",
      "Don't give in under pressure and don't counter-attack. Stay calm, name what's happening, and make your decision on your own timeline.",
      "Buy time: \"I'm not deciding right now. I'll think about it.\" Name the pattern without insults: \"I feel like I'm being pressured with guilt, and that makes it harder to say yes.\" Hold your decision kindly and repeat it as needed. Offer what you genuinely can, not what is demanded. If someone threatens to hurt themselves, take it seriously every time: stay calm, don't leave them alone if they are in danger, and call emergency services or a crisis line (988 in the US). Their safety matters, and so does getting them real help beyond you.",
      "Practice one line out loud: \"I'm not deciding right now. I'll get back to you.\""),
  Lesson("rp_safe", "Being the right partner",
      "Being a good person isn't the same as being a good partner. The right partner is consistent, stays in hard conversations, respects you in disagreement and keeps growing.",
      "Plenty of good people are hard to be with: they mean well but disappear when things get tense, forget what they promised, or stop growing once the relationship feels settled. Aim for the boring, powerful things: do what you say, stay in the room when it's uncomfortable, disagree without contempt, and keep working on yourself without being asked. Love is mostly shown in how you handle ordinary days.",
      "Ask yourself honestly: in which of these four do I fall short? Pick one to work on."),
  Lesson("rp_safe", "Questions that open them up",
      "Better questions get real answers. \"How was your day?\" gets \"fine.\" Try \"What was the hardest part of your day?\"",
      "A few that work: \"Do you want advice, or do you want me to listen?\" (this one alone prevents a lot of arguments). \"Do you still feel loved by me?\" \"What's on your mind that you haven't told me?\" \"What can I take off your plate this week?\" \"What made you feel close to me lately?\" Ask one, then really listen. Don't defend, fix or redirect to yourself.",
      "Ask one of these tonight and only listen."),
  Lesson("rp_safe", "Small things that add up",
      "Feeling cared for is built from small, repeated actions: acting on their worries, walking them out, believing them, noticing what they need.",
      "Ask people in long happy relationships what matters and they rarely mention big gifts. They mention a partner who took their worry seriously even when he thought it was minor, who walked them to the car, who tucked the blanket in, who said \"I believe you,\" who never yelled, who noticed their social battery was low. These cost almost nothing and say \"I'm paying attention to you.\"",
      "Do one small, unasked thing for someone you love today."),
  // ---------- Reset: money basics (plus additions to r_tools and r_direction) ----------
  Lesson("r_life", "Pay yourself first",
      "Move money into savings the day you get paid, before you spend anything. Saving what's left over rarely leaves anything.",
      "Set up an automatic transfer to a separate savings account on payday, even a small amount. Treat it like a bill you owe your future self. Because it happens first, you adjust your spending to what's left instead of hoping to save at the end of the month. Increase it a little whenever your income goes up.",
      "Set up one automatic transfer on your next payday, any amount."),
  Lesson("r_life", "Get one paycheck ahead",
      "Living on last month's money instead of this month's removes a lot of stress. Build a buffer of one month's expenses, slowly.",
      "When every bill depends on the next paycheck arriving on time, any surprise becomes a crisis. Aim to have one month of expenses sitting in your account, then pay this month's bills from it while your new pay refills it. Build it gradually from savings and windfalls. It is not exciting, but it turns emergencies into inconveniences.",
      "Work out what one month of your expenses actually costs. That's your buffer target."),
  Lesson("r_life", "Cut one expense",
      "You don't need a brutal budget. Find one recurring cost you don't really value and cancel it this week.",
      "Look through the last three months of spending for subscriptions, memberships and habits you wouldn't pick again if you were choosing today. Cancel one. Then move that amount straight into savings so the win is visible. Repeat monthly. Small cuts that stick beat big budgets that collapse in a week.",
      "Open your bank app, find one subscription you barely use, and cancel it."),
  Lesson("r_life", "Know your real monthly number",
      "Most people guess what their life costs and guess low. Add up three months of spending, including irregular bills, and divide by three.",
      "Include the things that don't come monthly: car repairs, gifts, insurance, annual subscriptions, replacing a phone. The real number is usually higher than the one in your head. Once you know it, every other money decision gets easier: how much buffer you need, what you can afford, how much to save.",
      "Pull three months of statements and calculate your real monthly number."),
  Lesson("r_tools", "Learn so it sticks",
      "Try to recall before you look something up, explain it out loud in 60 seconds, and take a short walk after learning.",
      "Pulling information from memory strengthens it far more than rereading. So before you search, give your brain a moment to try. After you learn something, explain it as if teaching a friend, without notes. Use a new word the same day. A short walk after a study session may help it settle. Regular exercise is one of the best-supported habits for brain health.",
      "After reading something today, close it and explain it out loud in one minute."),
  Lesson("r_tools", "Let go of what you can't control",
      "Accepting something isn't approving of it. It's deciding to stop spending energy fighting what already happened.",
      "Sort a worry into two piles: what you can influence and what you can't. Put your effort into the first. For the second, acknowledge the feeling, let yourself be disappointed, and then turn your attention back to your next action. Replaying, checking and comparing keep old pain alive. Letting go is a practice you repeat, not a single decision.",
      "Write down one thing you keep replaying. Next to it, write the one part you can actually act on."),
  Lesson("r_direction", "Write to your future self",
      "A letter to yourself one year from now makes the future feel real, which makes today's choices easier.",
      "Tell future you what you're working on, what you hope has changed, and what you're doing now to get there. Research has found that people who write to their future selves make better long-term choices in the weeks after. Seal it, set a reminder for a year from now, and read it then.",
      "Write a one-page letter to yourself a year from today."),
  // ---------- Speak: direct, not harsh ----------
  Lesson("sp_direct", "Words that sound sure",
      "Small word swaps change how confident you sound: \"I'll make it happen\" instead of \"I'll try\", \"thanks for your time\" instead of \"sorry to bother you.\"",
      "Swap \"I want\" for \"my goal is\", \"no problem\" for \"happy to help\", \"I'll try\" for \"I'll make it happen\" (only if you will), \"this is bad\" for \"this needs work\", \"you're wrong\" for \"I see it differently\", \"I don't know\" for \"I'll find out\", and \"I hope\" for \"I'm confident\" when you are. The point is accuracy, not bravado.",
      "Catch yourself saying \"sorry\" when you mean \"thank you\" and swap it once today."),
  Lesson("sp_direct", "Answering a put-down",
      "You don't need a cruel comeback. A calm, short reply shows the comment didn't land and ends it.",
      "Options: a calm question (\"What do you mean by that?\"), a neutral statement (\"That wasn't kind\"), a light agreement that drains it (\"Could be\"), or simply moving on without reacting. Cruel comebacks feel good for a second and usually escalate things or make you look worse. If someone keeps doing it, that's a boundary conversation, not a battle of wit.",
      "Pick one calm reply you'll use next time someone takes a jab."),
  Lesson("sp_direct", "Disagreeing without a fight",
      "Show you understood their point first, then give yours. \"I see why you think that. I see it differently because…\"",
      "People argue harder when they feel unheard. Summarize their view in a sentence they'd agree with, then give your view and your reason, briefly. Talk about the issue, not their character. Leave room for both of you to be partly right. You can end a disagreement without a winner: \"Let's think about it and come back to it.\"",
      "In your next disagreement, summarize their point before giving yours."),
  Lesson("sp_direct", "Ask for what you need",
      "Hints rarely work. Name the request, make it specific and make it easy to say yes or no.",
      "\"It would be nice if someone helped more\" invites nothing. \"Could you handle dinner on Tuesdays?\" is clear. State what you need, why it matters in one sentence, and accept that they might say no. Asking directly respects both of you and saves weeks of quiet resentment.",
      "Turn one hint you've been dropping into a clear request."),

];
