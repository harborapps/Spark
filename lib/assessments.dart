// Self-assessments: rate yourself 1–5 on each statement. Every result is saved
// with per-item scores so progress can be compared over time.
import 'repair_content.dart'
    show relationshipCheck, relationshipTips, steadinessItems, steadinessTips;
import 'reset_content.dart' show lifeCheck, lifeCheckTips;

class SelfAssessment {
  final String id;
  final String section; // People, Reset, Repair, Speak
  final String title;
  final String blurb;
  final String intro;
  final List<List<String>> items; // [name, statement]
  final Map<String, String> tips;
  final String histKey;
  const SelfAssessment(this.id, this.section, this.title, this.blurb, this.intro,
      this.items, this.tips, this.histKey);
}

const _rateIntro =
    '1 = not true for me yet, 5 = very true. Think about the last few weeks, not your best or worst day. Be honest; only you see this.';

const socialItems = [
  ['Friends', 'I see friends at least once a week.'],
  ['Regulars', 'I have places or groups where people know my name.'],
  ['Starting', 'I start conversations with new people without much trouble.'],
  ['Following up', 'I follow up and make plans instead of waiting.'],
  ['Inviting', 'I invite people to things.'],
  ['Visibility', 'My social media honestly shows my real life.'],
  ['Support', 'I have someone I could call at 2 a.m.'],
  ['New people', 'I meet at least one new person most months.'],
  ['Groups', 'I feel comfortable in group settings.'],
  ['Overall', 'I am happy with my social life.'],
];

const socialTips = {
  'Friends': 'Set one standing weekly plan with a friend.',
  'Regulars': 'Pick one weekly regular from the Social tab and go four weeks in a row.',
  'Starting': 'Use the shared moment for an opener (Conversation module).',
  'Following up': 'Text within 24 hours with a specific plan.',
  'Inviting': 'Make one low-pressure invitation this week (Invitations tab).',
  'Visibility': 'Post one honest photo of something you actually did.',
  'Support': 'Check in with the one or two people closest to you.',
  'New people': 'Say yes to one event where you will know almost nobody.',
  'Groups': 'Add one short point with a connector next time you are in a group.',
  'Overall': 'Re-read the Start tab and pick the one engine to focus on.',
};

const confidenceItems = [
  ['Promises', 'I keep the promises I make to myself.'],
  ['Saying no', 'I can say no without a long explanation.'],
  ['Rejection', 'I handle rejection without spiraling.'],
  ['Speaking up', 'I speak up when I have something to say.'],
  ['Self-care', 'I take care of my health and appearance.'],
  ['Alone', 'I am comfortable spending time alone.'],
  ['Asking', 'I ask clearly for what I want.'],
  ['Approval', 'I feel okay without other people’s approval.'],
];

const confidenceTips = {
  'Promises': 'Make one small promise a day and keep it (Reset course).',
  'Saying no': 'Keep your next no to one sentence.',
  'Rejection': 'Read "Doubts that hold you back" and treat a no as information.',
  'Speaking up': 'Try the groups lesson in the Speak course.',
  'Self-care': 'Pick the habit people notice that you do least (Reset course).',
  'Alone': 'Plan one solo outing you would genuinely enjoy.',
  'Asking': 'Use feeling, need, request once this week (Repair scripts).',
  'Approval': 'Write a proof list of things you did well this month.',
};

const disciplineItems = [
  ['Wake time', 'I wake at a steady time most days.'],
  ['First hour', 'I keep my phone out of the first part of my morning.'],
  ['Priorities', 'I do my most important task before distractions.'],
  ['Finishing', 'I finish what I start.'],
  ['Planning', 'I plan my week.'],
  ['Bouncing back', 'After a miss, I get back on track the next day.'],
  ['Scrolling', 'I spend little time scrolling without meaning to.'],
  ['Movement', 'I move my body most days.'],
];

const disciplineTips = {
  'Wake time': 'Set one wake time for the whole week, weekends included.',
  'First hour': 'Charge your phone outside the bedroom.',
  'Priorities': 'Choose tomorrow’s one task tonight (Today tab).',
  'Finishing': 'Close five small open loops this week.',
  'Planning': 'Run the Sunday 10-minute plan (Plans tab).',
  'Bouncing back': 'Write your "bad day" version of the routine.',
  'Scrolling': 'Unfollow ten accounts that leave you feeling worse.',
  'Movement': 'Add a 10-minute walk after dinner.',
};

const communicationItems = [
  ['Raising issues', 'I bring up problems calmly and early.'],
  ['Listening', 'I listen without interrupting or planning my reply.'],
  ['Other side', 'I can see the other side, even when I disagree.'],
  ['Apologizing', 'I apologize fully, without "but", when I am wrong.'],
  ['Pausing', 'I take a break instead of saying things I regret.'],
  ['Repairing', 'After a disagreement, I help us make up and move on.'],
  ['Needs', 'I say what I need clearly instead of hinting.'],
  ['Appreciation', 'I show appreciation often and specifically.'],
];

const communicationTips = {
  'Raising issues': 'Use the "Bringing up something hard" script.',
  'Listening': 'Reflect back once before responding in your next talk.',
  'Other side': 'Use one validating sentence before sharing your view.',
  'Apologizing': 'Practice the "Apologizing for real" script.',
  'Pausing': 'Agree on a break signal (Fighting fair module).',
  'Repairing': 'Pick two repair phrases you can use mid-argument.',
  'Needs': 'Turn your most common complaint into a need and a request.',
  'Appreciation': 'Say one specific thank-you every day this week.',
};

const speakingItems = [
  ['Being understood', 'People rarely ask me to repeat myself.'],
  ['Pace', 'I speak at a calm, steady pace.'],
  ['Fillers', 'I use few filler words like "um" and "like".'],
  ['Getting to the point', 'I get to my point quickly.'],
  ['Explaining', 'I can explain complicated things simply.'],
  ['On the spot', 'I stay composed when put on the spot.'],
  ['Groups', 'I speak up in group conversations.'],
  ['Words', 'I find the right word when I need it.'],
  ['Voice', 'My voice sounds steady and clear.'],
  ['Enjoyment', 'I enjoy speaking rather than dreading it.'],
];

const speakingTips = {
  'Being understood': 'Do the pen drill daily for a week (Drills tab).',
  'Pace': 'Read one paragraph aloud 20 percent slower than feels normal.',
  'Fillers': 'Do a one-minute talk and count fillers (Talk tab).',
  'Getting to the point': 'Lead with the bottom line in every update this week.',
  'Explaining': 'Explain something from your hobby using one comparison.',
  'On the spot': 'Use "what, so what, now what" on the Talk tab.',
  'Groups': 'Add one short point with a connector in your next group chat.',
  'Words': 'Use the word of the day once, every day this week.',
  'Voice': 'Do five belly breaths before calls and end statements down.',
  'Enjoyment': 'Pick topics you love on the Talk tab and record yourself once.',
};

const selfAssessments = [
  SelfAssessment('sa_social', 'People', 'Social life',
      'Friends, regulars, invitations and support.', _rateIntro, socialItems,
      socialTips, 'sa_social_hist'),
  SelfAssessment('sa_confidence', 'People', 'Confidence',
      'Self-trust, rejection, speaking up and asking for what you want.',
      _rateIntro, confidenceItems, confidenceTips, 'sa_confidence_hist'),
  SelfAssessment('sa_life', 'Reset', 'Life check',
      'Sleep, body, money, work, home, friends, mood, direction and admin.',
      _rateIntro, lifeCheck, lifeCheckTips, 'reset_life_hist'),
  SelfAssessment('sa_discipline', 'Reset', 'Discipline',
      'Mornings, priorities, planning, bouncing back and movement.', _rateIntro,
      disciplineItems, disciplineTips, 'sa_discipline_hist'),
  SelfAssessment('sa_relationship', 'Repair', 'Relationship check',
      'Feeling heard, trust, fair fights, closeness and support.', _rateIntro,
      relationshipCheck, relationshipTips, 'repair_check_hist'),
  SelfAssessment('sa_communication', 'Repair', 'Communication',
      'Raising issues, listening, apologizing, pausing and repairing.',
      _rateIntro, communicationItems, communicationTips, 'sa_communication_hist'),
  SelfAssessment('sa_steadiness', 'Repair', 'Steadiness',
      'Staying calm, not chasing, reliability and keeping your own mood.',
      _rateIntro, steadinessItems, steadinessTips, 'sa_steadiness_hist'),
  SelfAssessment('sa_speaking', 'Speak', 'Speaking',
      'Clarity, pace, fillers, getting to the point and composure.', _rateIntro,
      speakingItems, speakingTips, 'sa_speaking_hist'),
];

List<SelfAssessment> assessmentsFor(String section) =>
    selfAssessments.where((a) => a.section == section).toList();
