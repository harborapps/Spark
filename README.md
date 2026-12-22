# Spark

Random ideas, one tap at a time:

- **Hooks**: open-loop lines that start a story, post or talk and hold attention until you pay them off.
- **Grow**: small self-improvement actions across the six areas of life.
- **Create**: projects, writing prompts, conversation starters and things to try.

Ideas never repeat until you've seen the whole set. Star ideas to save them. Everything stays on the device: no account, no tracking.

## People tab

A 12-week program for building a sober, social life worth joining: daily foundations, weekly regulars, an honest profile and low-pressure invitations. It has checklists, a weekly scorecard, matched videos, and Spark buttons that pull ideas fitting each section. The Course tab has 8 modules (Relationships, Reading people, From texting to real life, Conversation, Friendship and belonging, Confidence and mindset, Boundaries and conflict, Discipline and direction), each with lessons and a quiz. Edit `lib/program_content.dart`, `lib/course_content.dart` and `lib/quiz_content.dart` to change it. Add new lessons at the end of the list so saved progress stays correct.

## December 2026 additions

- **Reset moved to Shell.** Spark now focuses on people and learning: Ideas, People, Repair and Speak. Self-improvement tools (routines, reset plans, the 90-day program and journaling) live in Shell. The Presence and small things module moved into People.
- **People > Learn:** "Rank it" tier games (dating moves by game theory, social habits, psychology myths) and a dating-terms glossary. New Pace and investment module, a nice-guy habits lesson and an "Am I over-investing?" self-check.
- **People (Dec 21):** Attachment patterns check on the Test tab (anxious and avoidant scales, saved history, not a diagnosis), an Attachment and overthinking module, and lessons on moving past just friends and situationship clarity.
- **Repair:** Feeling safe together module (six unsafe patterns, four ground rules, emotional blackmail and how to answer it) and a "24 days of us" plan.
- **Speak:** Direct, not harsh module and more word swaps. More conversation prompts in Ideas.

## Repair tab

Course, scripts, conflict steps, reconnect plans, trust plans and self-checks for repairing relationships. The Steady tab has a 10-minute daily practice with a 2-minute breathing settle, a "Before you send" message check (nothing typed is saved), a say/do promise tracker, three fix-it mistakes and a plan for when someone needs space or says it is over. Course modules "Steady, not pressuring" and "Space, endings and letting go" each have a quiz, and there is a Steadiness self-check on the Test tab. Content lives in `lib/repair_content.dart`; the Steady tab is `lib/steady.dart`.

## Other apps

About > "Try our other apps" links to Shell and BodiZen, with a web app and Android APK link for each.

## Builds

Every push to `main` runs GitHub Actions, which:
- builds an arm64 Android APK and attaches it to a new GitHub Release
- builds the web app and publishes it to GitHub Pages

Edit `lib/ideas.dart` to add or change ideas.
