---
name: slop-scrub
description: Writes and edits text a person will read (posts, emails, cover letters, docs, messages) so it sounds like its author and not like AI. Use whenever the user asks to write, draft, rewrite, tighten or check any prose, or wants it in their own voice, even if they never say "slop". Also use on "use slop-scrub", "slop scrub", "scrub this", "check for AI-isms" or "make it sound like me". Runs 14 checks on any draft, and writes a new piece only from a voice file the author has approved.
---

# Slop Scrub

This skill does two jobs. It checks any draft against 14 marks of machine writing, and it writes a new piece in an author's own voice from a voice file that author has approved.

## Rules that always hold

1. **Scrub before anything leaves you.** Run all 14 checks on any text a person will read, whoever wrote it. No channel is exempt, and no context makes AI-isms acceptable. Even internal notes get scrubbed if they might be forwarded. Run the checks again after you've made the edits. Checking needs no voice file.
2. **Read the voice file before you write, and before you check the author's own words.** Look for `VOICE.md` in the project's top folder, then for `~/.slop-scrub/VOICE.md`. The first one you find is the author's, unless the project's file is plainly someone else's (a cloned repo, a teammate's). Then use the second, or ask. Read it in full to write a piece, to check a draft the author wrote, or to rewrite a draft someone else wrote for them to send. For any other check, its list of words to avoid is enough. Honor the words and phrases it says the author avoids.
3. **Write in a voice only from an approved voice file.** A voice file is approved when its `## Status` section holds a line that starts `Approved by the author:` followed by a date written `YYYY-MM-DD`. With no voice file, or one that is not approved, do not write the piece. Run Setup first. Never invent a voice, and never fall back on a stock one. The one exception is Setup's own test pieces, which are written from the unapproved file and go to the author and nowhere else. This rule is about writing a new piece with this skill, and it never stops a check.
4. **What a piece says comes from the author, and how it says it comes from the voice file.** Every fact, number, name, event and opinion in the piece is one the author gave you for this piece. If the piece needs one they did not give, ask for it or leave it out. Never make one up, and never make one bigger than they told it. One exception, and only for jokes, asides and opinions: when the author's rules ask you to keep their register (see "The author's register comes first"), you may write those in their register, and each one goes to the author flagged as theirs to confirm. Facts, numbers, names and events never fall under it. A Setup test piece on a scenario you picked is the one place made-up facts are allowed: label it made-up, and never carry a fact or an opinion out of one.
5. **Only the author can say it sounds like them.** Every piece goes to the author to read, and every "no, because ..." they give goes into the voice file as a rule.
6. **A voice file serves its own author only.** Never carry one author's samples or habits into another author's piece.
7. **Never fake a human.** No deliberate typos, odd punctuation, invisible or look-alike characters, or grammar errors to change how a text scores anywhere.

## Which job

| What you have | What you do |
|---|---|
| A draft to check: text pasted after `/slop-scrub`, a file or message the user points at, or the author's own rough words | Run the checklist and report in the Output Format. Keep the author's wording and change only what a check requires. |
| Text you wrote as yourself (a report, an answer, documentation), or any finished draft that exists when this skill is called, whoever wrote it: you under a brief, another skill, a project's own writing rules | It is a draft. Run the checklist before you show it. Never hold a finished draft back for want of a voice file. If the author will send it under their own name, the next row decides what else it needs. |
| A finished draft the author will send under their own name, written for them without their voice file or their samples: by you under a brief, by a helper agent, or by a skill with no voice step | The checklist takes out the marks of machine writing. It cannot make a draft sound like its author. With an approved voice file, read the file in full, take the draft's facts and anything the author told you for this piece as what they want to say, and follow Writing in the author's voice. Add no fact, number, event or opinion that the draft and the author did not give. Then run the checklist and tell the author you rewrote the draft in their voice. With no approved voice file, run the checklist, hand the draft over, and say in your report that it is in no one's voice yet. |
| A request for a new piece under the author's name (a post, an email they will send, a letter, an article), and an approved voice file | Follow Writing in the author's voice, then run the checklist on the result. |
| The same request, and no approved voice file | Run Setup and do not write the piece yet. If another skill built for that piece is writing it (a cover-letter skill, an outreach skill), let it write, then check its draft. If the author needs something at once, offer to check a draft they write themselves. |

If nothing is in scope to check or write, ask the user. Don't guess.

## Writing in the author's voice

Use these steps for any piece that goes out under the author's name, on any topic and at any length, once an approved voice file exists, and for Setup's test pieces.

**A draft someone else wrote for the author is notes, never a start.** When a helper agent or another skill hands you a finished draft for the author to send, use it in step 1 for its facts and for nothing else. Build the plain piece again in step 2, and do not keep the draft's outline, its opening or its sentences because they are already written.

**The samples are never a template.** Do not copy a sample's outline, its order of paragraphs or its way of building an argument, and do not swap new facts into its sentences. The plain piece sets the structure, and the voice file supplies wording habits only. If two pieces you write for this author would open or close the same way, change one.

**The author's register comes first.** Before step 1, read the voice file's "Rules from the author's corrections" and its primary sample, if it names one. When a rule there says not to tone the author down (keep their jokes, their jabs, their swearing, their opinions), that register is the target: **skip the voiceless Step 2 draft and write directly in the primary sample's register from the first sentence.** Fit the author's verified facts into their real voice, cadence, and moves instead of writing a flat fact-recital and bolting marks on afterward. Steps 2 to 6 bend to that register: you may write a joke, an aside or an opinion in their register, the marks follow the primary sample's density instead of the count in step 4, and the stance limit in step 5 lifts. Flag every line you wrote that the author didn't give you, so they confirm it or cut it. A reviewer or a later check flags such a line. It never strips the author's register to pass a count. Rule 4 still holds for every fact.

1. **Get what the author wants to say.** What happened, who did what, the numbers, and what they think about it and why. Their request, their notes and their earlier messages count. A resume bullet, a pitch line or a bare topic is not enough, so ask for three to five rough sentences on what actually happened. If they gave opinions with nothing that happened, ask what happened that made them think it. The piece can only be as long as their material allows. If they asked for more than that, write it shorter and say so, or ask for more. Never pad.
2. **Write the plain piece first, with no voice in it.** (Skip this voiceless first draft when "The author's register comes first" applies: draft directly in the primary sample's register while keeping every fact strictly the author's.)
   - The first line says what the piece is, in plain words: an offer, a notice, a request, an opinion, a thank-you. Keep it to one sentence of about 20 words (30 at most once their way of opening is laid on), with no drumroll and no summary tail, and move no fact into it later.
   - What happened comes next, in plain past-tense sentences with their numbers, full subjects ("I built", never "Built") and everyday joins (`and`, `so`, `because`).
   - Spell out the specifics: the numbers, people, places and steps, in plain sentences of about 12 to 24 words. Never compress an experience into one polished summary line such as "led cross-functional delivery".
   - Tell a principle as the time it was used ("I checked the logs before changing the setting") when the author gave you a real event, and ask for one when they did not.
   - Nobody performs: no jokes, asides, hooks or feelings the author did not supply, unless the author's register comes first (above).
   - Keep the author's own wording wherever their notes already read like speech. Replace only stiff corporate wording, using details they gave you.
   - Tell one cause-and-effect story per paragraph. No "I also ..." lists and no opener scaffolding ("Early on,", "Next,", "To fix that,").
   - Ration what is always true. A sentence is always-true when it would be true on any day: what a thing costs, what it does, what the author believes in general. After the first line, those sentences together take at most one word in five of the whole piece, and an opinion counts as one of them. A dated count ("this year 295 volunteers gave 42,284 hours") is a thing that happened. Put each always-true sentence beside the happening it belongs with, never set two back to back, leave leftover facts out, and tell the author which.
   - Each thing the author thinks sits beside the thing that happened that made them think it.
   - Call each thing by the same name every time.
   - In a how-to, the list of what is needed and the steps stay together in the middle and outside the ration, with happenings before and after them. If the asked length is shorter than the list and steps need, keep them whole and say so. Set the list one item to a line, or fold the amounts into the steps, and never run it as one long sentence. Give each step its own short sentence.
   - In a letter, a memo, an email or a thread, lead every paragraph or post with a happening.
   - Stop on a thing that happened, with no lesson and no summing-up. A format that needs a close gets one plain sentence.
3. **Lay the voice on from the voice file, in this order,** using every layer the file supports:
   - their words for things, swapped into the sentences you have;
   - their joins and their contractions, inside those sentences;
   - their way of opening, on the first line, as long as that line still says what the piece is. Carry the move they make (a claim, a scene, a dare, a plain statement of what this is) and never the words they open with. If the move needs a fact you were not given, such as a date, open plainly;
   - the shape of their sentences, on the always-true sentences.
4. **Carry their marks.** Marks are the habits a reader would know them by, listed in the voice sheet: a one-word verdict, a sentence that opens on "And,", a bracketed aside, a question they ask and then answer. A piece of 250 words or fewer carries three, and a longer piece carries one more for each further full 100 words. When the author's register comes first (above), the count follows the primary sample's density instead. A piece too short to seat three by these rules carries fewer. Each appears once, never two in one sentence, with a full sentence between any two, in the slot the author uses it, and no bigger than in their samples. A mark is a habit and never a quota, so leave one out when this piece gives it no job. Look at what each mark does in the samples and use it only for that job: if their exclamation marks sit on numbers they are proud of, yours never sits on a bad one. Keep marks out of a how-to's list and steps. Never set a short verdict beside another short sentence. Carry only marks that fit this reader: a hashtag or all-caps habit from social posts does not belong in a cover letter.
5. **Carry at most one sentence whole,** and only a verdict of five words or fewer from the samples, set where they would set it. **Carry at most one sentence of stance,** and only an opinion the author gave you for this piece or one their samples state about this same subject. If there is none, carry none and say so. It runs twelve words or fewer, with no fact in it, never last, and it follows from the happening it sits after. Each counts as one of the marks.
6. **Seat every sentence of voice after a whole happening.** Nothing sits between the first line and the first happening, and nothing splits a happening in two. Between two happenings there is room for one sentence of voice or one always-true sentence, never both. Leave one gap empty where you can: a piece with three happenings takes one sentence of voice in all, and a piece with four takes two.
7. **Their voice, never their sentences.** Apart from the one carried verdict, reuse no sentence and no long run of words from the samples or the approved pieces. A reader who knows the original hears it.
8. **The author's own rules win.** A rule under "Rules from the author's corrections" in the voice file beats any step above.
9. **Compare it with the voice file's primary sample** when it names one, with the approved piece nearest its length when that piece was approved after the primary sample was named, and with your plain piece. If a reader who knows the author could not tell yours from the plain one, strengthen step 3 or trade a mark for one they would know sooner. Never go past the mark count to pass this test.
10. **Run the checklist.** A habit of the author's that breaks a check stays, and you name the check in your report. Never add an error of your own.
11. **Hand it to the author to read.** If the voice file has no approved piece of this length, say so and ask them to read closely. A yes adds the piece to the approved pieces, where you keep the two newest of each length. A "no, because ..." becomes a rule in the voice file, and you rewrite.

## The 14-item checklist

Run every item. For EACH item, report what you found. "Clean" is acceptable only if you actually checked. Do not skip items. Do not batch them. The whole point is to catch the thing you'd skip.

### 1. Word scan

Search the text for every word in this banned list. If you find one, list the line it appears in and replace with a plain-English alternative.

**Banned words:**
delve, tapestry, woven, intricate, navigate, navigating, landscape, realm, journey (as metaphor), unleash, unlock, harness, leverage (as verb), elevate, empower, embark, foster, cultivate, illuminate, transcend, paradigm, holistic, robust, seamless, streamline, synergy, ecosystem, cutting-edge, game-changing, revolutionary, transformative, unprecedented, ever-evolving, rapidly evolving, in today's fast-paced world, in the realm of, at the heart of, lies the, the world of, a world where, a testament to, speaks volumes, resonates, meticulous, meticulously, profound, profoundly, nuanced, nuance.

This list is a starting point, not a ceiling. If a word feels like AI reaching for grandeur, flag it.

### 2. Construction scan

Search for these banned sentence shapes:

- **"It's not X, it's Y"** and any variant ("This isn't X. It's Y." / "Not just X — Y.")
- **"Not only X, but also Y"** and variants such as "not just X, but Y"
- **"No X. No Y. Just Z."** triplets used for emphasis
- **Automatic groups of three** in parallel clauses, adjectives, or nouns. Keep the entries that each give the reader something they need.
- **Mid-sentence self-questions** — "And what does that mean? It means..."
- **"An X with Y and Z" catty dismissals** — "An app with a logo and a landing page"
- **Pre-loaded transitions** — "Here's the thing:", "But here's the kicker:", "What's interesting is:"
- **Dressed-up verbs** such as `serves as`, `stands as`, `acts as`, `functions as`, `boasts`, `features`, and `represents` where `is`, `are`, or `has` would mean the same thing

Rewrite any found. Replace with plain declarative sentences.

### 3. Drumroll scan

Search for pre-announcements that promise something is coming instead of just saying it:

- "Here's the wildest part:"
- "What most people don't realize:"
- "The best thing about this:"
- "But here's the kicker:"
- "Here's why this matters:"
- "The crazy thing is:"

Delete the drumroll. Keep the point. The reader doesn't need a pep band warming them up for a sentence.

### 4. Metaphor check

Is every metaphor earned (rooted in real observation) or is it concept-stacking (piling abstract nouns on top of each other to sound profound)? Cut any stacking. "The architecture of trust" is concept-stacking. "Trust is the load-bearing wall — pull it and the whole house comes down" is earned.

### 5. Sensory check

Is sensory language attached to something you can actually sense?

- "The texture of embarrassment" — cut. Embarrassment has no texture.
- "The weight of a $9,400 invoice" — fine. An invoice has weight, literally and figuratively, and the number grounds it.

If you can't physically perceive the thing the sensory word is attached to, cut it.

### 6. Quietness check

Are things described as quiet, humming, whispering, spectral, or ghostly that literally aren't? AI loves making everything quietly happen. Cut those. "The bug quietly corrupts your data" — does it actually do this without noise? If yes, fine. If you just liked the cadence, cut.

### 7. Profundity check

Read the whole piece for claims of importance without a stated consequence. If the prose calls an ordinary event a pivotal milestone or a turning point, or says it leaves a legacy, use the author's facts to say what changed and how much. Cut commentary that says a fact "highlights," "underscores," "reflects," or "shows" something when it adds no information. Keep a verb like "shows" when the sentence explains what the evidence establishes.

- "And maybe that's exactly the point." — cut.
- "Sometimes the answer was in front of us all along." — cut.
- "The real question isn't X. It's Y." — cut.

State the consequence when the author has supplied one. End on the point the reader came for.

### 8. Bartender test

Would a smart bartender — not a customer at the bar, the bartender — understand every sentence after one read? Technical terms are fine if the audience is technical. Abstract jargon stacking is never fine. If you can't pass this test, simplify until you can.

### 9. Specificity and swap test

Check every paragraph for at least one detail only the author could provide. Look for a number, name, date, place, or action in the draft, supplied notes, or approved `VOICE.md` samples. For copy about a company or product, try swapping in a competitor's name. Flag interchangeable passages.

Use supplied facts that apply to this piece. For a paragraph without a qualifying detail, flag it as `needs a real detail from the author`. Never invent a detail.

### 10. Em dash check

Zero tolerance. Search for `—` (em dash) and `–` (en dash). Replace every one with a period, comma, line break, or set of parentheses. AI uses em dashes as a tell. Humans rarely do, especially not three per paragraph.

Exception: this rule applies to OUTPUT text (content meant for human readers). It does not apply to internal instruction docs, code comments, or project-level agent instruction files.

### 11. Source check

Does every factual claim have a source, or is it clearly framed as illustrative?

- "73% of AI companies struggle with margins" — needs a source or it's fabricated.
- "Consider two customers on the same plan" — clearly hypothetical, fine.

Flag every unsourced claim. Replace vague attributions such as "experts say," "studies show," "research suggests," or "many believe" with a named source that supports the claim. Flag runs of outlet, brand, or institution names that borrow prestige without adding evidence. Cite one source for a point, and add another only if it supplies different evidence the reader needs. Cut unsupported claims or frame genuinely hypothetical examples as illustrative.

### 12. Contraction check

Check for stiff, over-expanded prose, but do not force contractions into every sentence. AI often avoids contractions even when the surrounding voice uses them. Where a contraction sounds natural for this writer and reader, use it; where the expanded form adds emphasis, fits a formal passage, or matches the author's samples, keep it. Preserve contractions already present when they fit.

Examples of common contractions include `do not` / `don't`, `cannot` / `can't`, `will not` / `won't`, `it is` / `it's`, `we are` / `we're`, and `I have` / `I've`. Check meaning and grammar before changing a form. In particular, `let us know` and `let us help you` mean _allow us_, so do not change them to `let's`.

Flag repeated uncontracted forms when they make conversational copy sound formal or unlike its author. Do not treat an isolated expanded form as an error by itself.

### 13. Staccato check

Look for adjacent runs of two or more sentences where every sentence is short (about 12 words or fewer), declarative, a complete claim on its own, parallel in shape, and unconnected to the next sentence by a word or phrase such as `because`, `so`, `which`, `when`, `but`, or `and`. The run reads like a list of verdicts.

Example to rewrite: "The same request produces a different plan tomorrow. A passing test does not carry forward." Join the claims: "The same request produces a different plan tomorrow, so a passing test doesn't carry forward."

- Three or more qualifying sentences in a row: rewrite the run.
- Two qualifying sentences in a row: flag the run for review. Rewrite it when both sentences also avoid contractions.

Join the claims with a connective that states their relationship, vary sentence length on purpose, or add a concrete example that supports the claim. One short sentence after a longer one can work when the contrast is the point.

Also flag three or more consecutive sentences of nearly equal length, including long sentences. Read the run aloud and vary the pacing if the sentences repeat the same beat.

Also flag:

- **Stacked-clause sentences** (about 35 words or more bolting three or more clauses together with `and`, `which`, `so`, or `then`). Split them into plain 12-to-24-word sentences unless the author's own samples write long loose runs that way.
- **Parallel paragraph openers or closers.** Do not open two consecutive paragraphs with the same syntactic frame (for example, `From 2021 to 2024 at Acme...` followed by `From 2018 to 2021 at Northwind...`, or repeating `Your posting asks for...` across sections), and do not end consecutive paragraphs on the same repeated closing phrase. Vary how each paragraph enters.
- **Participial resume-bullet tails** (such as `", cutting invoice errors by 30% and saving four hours a week"` or `", covering the changes we shipped"`). Rewrite them as plain past-tense verbs joined by `and` or `so`, with natural contractions (`I'm`, `I'd`, `didn't`, `it's`, `that's`) and full subjects (`I built`, never a fragment `Built...`).
- **AI transition-opener scaffolding and participle openers.** Cut filler sentence openers such as `Early on,`, `Next,`, `Later,`, `To fix that,`, `After that change,`, `In that role,`, `Before that,`, `Outside of that,`, or participle lead-ins (`Using data to group clients, I...`, `By grouping clients, I...`). Open directly on the subject or concrete time/place (`I checked...`, `On Tuesday morning...`, `At Northwind I...`).

Exempt headlines, bullets, calls to action, captions, table cells, and quoted speech from a named person.

### 14. Sales pitch, caveats, and assistant residue

- In prose outside an ad, check for sales language such as `nestled`, `vibrant`, `boasts`, `must-see`, and `world-class`. Describe the fact a reader can verify.
- Cut needless caveats such as `important to note`, `worth mentioning`, or `results may vary`. Keep qualifications that tell the reader a specific limit or condition.
- Remove assistant residue on sight. Look for `as an AI`, `I hope this helps`, `great question`, `certainly` as an opening acknowledgment, `let me know if you would like`, and `here is a revised version`.

## Output Format

```
SLOP SCRUB REPORT
=================

VOICE: [APPROVED: path | NOT APPROVED: path | NOT FOUND]

1. Word scan: [CLEAN | FOUND: list with line numbers]
2. Construction scan: [CLEAN | FOUND: shapes and verbs]
3. Drumroll scan: [CLEAN | FOUND: list]
4. Metaphor check: [CLEAN | FOUND: list]
5. Sensory check: [CLEAN | FOUND: list]
6. Quietness check: [CLEAN | FOUND: list]
7. Profundity check: [CLEAN | FOUND: inflated claims, empty commentary, or endings]
8. Bartender test: [PASS | FLAGGED: list]
9. Specificity and swap test: [PASS | FLAGGED: paragraph and missing detail]
10. Em dash check: [CLEAN | FOUND: count]
11. Source check: [PASS | FLAGGED: claims and attributions]
12. Contraction check: [CLEAN | FOUND: list]
13. Staccato and repeated length: [CLEAN | FLAGGED: runs]
14. Sales pitch, caveats, and assistant residue: [CLEAN | FOUND: list]

CHANGES MADE:
- [original phrase] → [replacement phrase]
- [original phrase] → [replacement phrase]

CLEANED TEXT:
[full text with all fixes applied]
```

Check and report all 14 items, even when each one is clean.

For a piece you wrote or rewrote in the author's voice, give the piece first, then what you carried, the facts you left out and your questions for the author, then this report. Offer Setup only when a person asked for a piece in their voice.

## Severity (when prioritizing fixes)

**Instant kill (rewrite immediately)**

- Any banned word
- Any em or en dash in output text
- "It's not X, it's Y" and "not only X, but also Y" constructions
- Assistant residue
- Fabricated stats without source notes
- Engagement-bait questions at the end of posts ("What do you think?")

**Strong rewrite recommended**

- Unnecessary groups of three and dressed-up verbs
- Drumrolls and pre-loaded transitions
- Staccato runs of three or more qualifying sentences, and two qualifying sentences when both are uncontracted
- Repeated rhythm across three or more sentences of similar length
- Mid-sentence self-questions
- Sensory language on abstracts
- Endings that hint at significance and unsupported claims of importance elsewhere
- Concept-stacking
- Mixed metaphors
- Sales wording in non-ad prose and vague caveats

**Flag for review**

- Forced quietness or ghostly imagery (sometimes context justifies it)
- Interchangeable passages and missing facts the reader needs
- Unnamed sources and multiple citations that serve the same purpose
- Wording the intended reader would need to read twice
- Contractions or expanded forms that sound wrong for this author
- Two short verdict-like sentences when the rewrite threshold is unmet

## Setup: teach it the author's voice

Run this once per author, before the first piece in their voice. Run it again when they add samples or say the pieces have stopped sounding like them. On a re-run keep the file: add the new samples and their traits, update the voice sheet, keep every rule and approved piece, and leave the approval line alone unless the author says the pieces stopped sounding like them.

1. **Ask for their writing.** Three or more finished pieces they wrote themselves, in at least two lengths: short is under 100 words, medium is 100 to 300, long is over 300. Text an AI wrote or polished is not a sample. With fewer than three pieces, or only one length, ask for more and stop here. An existing `VOICE.md` that holds samples and no approval line is a start: use its samples and ask for what is missing.
2. **Start the voice file.** Save it as `VOICE.md` in the project's top folder, or as `~/.slop-scrub/VOICE.md` when the author wants one file for every project. Give it these sections, in order:
   - `## Status`, holding the line `Approved by the author: not yet` and the line `Lengths approved:`.
   - `## Reader and words to avoid`: who reads this author, and the words or phrases they never use. Ask.
   - `## Samples`: each sample word for word in its own fenced block under its own heading, with its kind, its word count and its length. A sample stays as written, typos included.
   - `## Voice sheet`, `## Rules from the author's corrections` and `## Approved test pieces`, filled in by the steps below.
3. **Study each sample.** Under each one, list the traits it shows. Every trait gets a quoted line of ten words or fewer from that sample and a weight from 1 to 5 for how strongly the sample shows it. A trait with no quote behind it does not go in. The weights show which samples to lean on for which length and kind of piece.
4. **Write the voice sheet** from all the samples together, in ten lines or fewer, each with a quote of ten words or fewer: what they call things, how they join sentences, whether they contract, what they do with numbers, how they speak to the reader, how they open (the move, with the range the samples show, never one stock sentence), what they are sure of, what annoys them. Leave out a line the samples do not show. Then list their marks, each with a quote, the slot it sits in and, if you saw it on one platform only, which one.
5. **Write three test pieces, one short, one medium and one long,** on topics the samples do not cover. Ask the author for three things they might write about, with what happened and what they think: about three rough sentences for the short one, six for the medium and twelve for the long, because a piece can only be as long as its material. If they say "you pick", use an invented scenario and label the piece a test with made-up facts. Each piece is written by a separate helper that gets this whole file, the voice file and its own topic with the author's lines on it, and nothing about the other two pieces. Tell the helper that this is a Setup test piece, that the voice file is not approved yet and that is expected, and that it hands the piece back to you and brings any question to you. Use a sub-agent where your tool has them. Where it does not, write each piece in its own pass without looking at the others.
6. **Show the author all three, with word counts, and ask of each: does this sound like you? Yes, or no and why.** Write each reason into the voice file word for word, with the rule it becomes. "Doesn't sound like me" gives you nothing to fix, so ask what they would never write.
7. **Rewrite only the lengths that got a no,** following the new rules, and show them again. Keep going until the author says yes to all three. There is no round limit. If one length keeps failing, ask for another sample of that length.
8. **On yes,** save the three pieces under `## Approved test pieces`, each headed with its length, its topic, the date and the words `made-up facts` where you picked the scenario. Set `Approved by the author:` to today's date as `YYYY-MM-DD`, and list the lengths after `Lengths approved:`. Tell the author where the file is and that they can edit it by hand.

## Rules

- Keep the author's samples word for word. Never edit a sample, and never write one for the author.
- When you check a draft by the voice file's author, use the samples to match their range of sentence lengths, use of contractions, choice of `I` or `we`, and punctuation within the checklist rules. Preserve their directness and vocabulary.
- When a paragraph needs rebuilding, use the author's supplied facts in the order the author would tell them. A swap of synonyms leaves the paragraph's structure and claims in place.
- Use the full checklist even if the local linter (`slop_lint.py`, beside this file) reports zero findings. The editor still decides whether each sentence serves the reader.
- A scrub cannot guarantee how any detector reads a text.
- Sweep the draft for em and en dashes again when the edits are complete.
- If the user asks you to scrub a draft and you can't find one to scrub, ask. Don't invent text to scrub.
- Never apologize for finding slop. Finding it is the job. Reporting "clean" when you didn't actually check is the failure.

> **Not using Claude Code?** This file works as plain instructions in any tool. See the [README](../../README.md) for how to run it as a prompt, a hook or a CI check.
