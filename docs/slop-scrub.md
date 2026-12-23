# slop-scrub: the full guide

The short version, with examples and results, is in the [README](../README.md#slop-scrub). This page holds how it learns your voice and writes in it, the local lint, the hook and the install notes. Run the commands from the top folder of the repo.

**The banned-word list is a starting point, not a ruling.** You'll disagree with parts of it, and you should. `leverage` and `robust` have honest uses. Open `skills/slop-scrub/SKILL.md`, edit the list in item 1, and make it yours. Forking it into something opinionated about *your* writing is the intended use, not a misuse.

**Install as a skill**

Copy the entire `skills/slop-scrub/` folder, including `slop_lint.py`.

- **Claude Code.** For personal use, copy it to `~/.claude/skills/slop-scrub/` and run `/slop-scrub`. [Claude Code skills](https://code.claude.com/docs/en/skills)
- **Codex.** Copy it to `~/.agents/skills/slop-scrub/` for personal use or to `.agents/skills/slop-scrub/` in the project. Invoke it with `$slop-scrub` or select it from `/skills`. [Codex skills](https://learn.chatgpt.com/docs/build-skills)
- **Other tools.** Paste the text below the `---` frontmatter in `SKILL.md` into your system prompt or custom instructions.

Setup builds your voice file (`VOICE.md`) with you, as [Teach it your voice](#teach-it-your-voice) describes. The strongest basis for the edit is the author's own wording, supported by their facts and approved samples. The checklist cannot guarantee a detector verdict. [Voice file template](../examples/VOICE.md.template)

With no voice file, the skill still checks a draft, working from the person's own draft and notes and flagging any detail they still need to supply. It writes no new piece in their voice until Setup is done.

### Local lint

Give the linter a UTF-8 file or pipe text into standard input. Use `--json` for structured results.

```sh
python3 skills/slop-scrub/slop_lint.py draft.txt
python3 skills/slop-scrub/slop_lint.py --json < draft.txt
```

Exit status is `0` for a clean scan, `1` for findings, or `2` for bad input. Beyond banned words and em dashes, the linter flags stacked multi-clause sentences, participial summary tails, transition-opener scaffolding, and parallel paragraph openers or closers as review items. Run the full checklist after the scan, since the linter cannot assess author voice or whether the claims are supported.

### Teach it your voice

**Setup runs once for each author.** Give the skill three or more finished pieces you wrote yourself, in at least two lengths: short is under 100 words, medium is 100 to 300, long is over 300. Text an AI wrote or polished doesn't count. With fewer pieces, or only one length, it asks for more and stops there.

It saves each piece word for word and studies it. Every trait it finds gets a quoted line of ten words or fewer from that piece and a weight from 1 to 5 for how strongly the piece shows it. Across all of them it writes a voice sheet, each line with a quote: your words for things, how you join sentences, contractions, numbers, how you speak to the reader, how you open, what you're sure of and what annoys you. It also lists the marks a reader would know you by.

It then writes three test pieces, one short, one medium and one long, on topics your pieces don't cover. You give each topic with what happened and what you think (about three rough sentences for the short one, six for the medium and twelve for the long), or say "you pick" and get a made-up scenario labeled as a test. Where your tool has sub-agents, a separate helper writes each one and knows nothing about the other two. Elsewhere each is written in its own pass. You get all three with word counts and say of each whether it sounds like you: yes, or no and why. Each reason goes into the voice file word for word and becomes a rule. It rewrites only the lengths that got a no, and keeps going until you say yes to all three, with no round limit.

**The voice file.** `VOICE.md` holds a status line, your reader and the words you avoid, your samples with their traits, the voice sheet, the rules from your corrections and the approved test pieces. The skill looks in two places and uses the first file it finds: `VOICE.md` in the project's top folder, then `~/.slop-scrub/VOICE.md`, your own copy for every project. A voice file is approved only when it holds the line `Approved by the author:` with a date, which Setup writes after your yes to all three. Until then that line reads `Approved by the author: not yet`. An older `VOICE.md` with samples and no such line counts as samples only, and Setup starts from those.

Run Setup again when you add samples, or when its pieces stop sounding like you.

### Writing in your voice

Tell it what happened and what you think, in a few rough sentences. It writes a plain piece from that first, then lays your voice on in layers from the voice file and carries a few of your marks. When your voice file names a primary sample and says not to tone you down, it skips the flat first draft and writes directly in that register from the first sentence, flagging any joke, aside or opinion it wrote in your register for you to confirm. It reuses none of your sentences apart from one short verdict at most. Then it runs the 14 checks and hands the piece to you to read.

Every fact, name, number, event and opinion comes from you. When what you gave it is too thin for the length you asked for, it asks for more or writes it shorter, and it never pads. A rule from your corrections beats every other writing step.

Only you can say whether it sounds like you. A yes adds the piece to your approved pieces, and a "no, because ..." becomes a new rule that it follows in the rewrite.

**A draft another agent wrote for you gets rewritten, too.** Say a helper agent, or a skill with no voice step, hands over a finished draft that you'll send under your own name. The 14 checks take out the marks of machine writing, and they can't make that draft sound like you. So when you have an approved voice file, the skill uses the draft for its facts only, writes the plain piece again and lays your voice on. With no approved voice file it runs the checks, hands the draft over and tells you it's in no one's voice yet.

In the test of 2026-11-30, 14 of 16 pieces written this way for two authors scored human on one of the leading AI writing detectors, at 71 to 489 words, and three AI readers that saw no names matched all 12 pieces they were shown to the right author. Both misses came from one request, a post of about 400 words that was mostly a list of test results. That was one afternoon, two authors and one detector, so treat it as evidence about how the text reads and never as a promise.

### As a hook in Claude Code and Codex

When your prompt names slop-scrub or asks for writing a person will read, such as a post, an email or a cover letter, the hook tells the model to load this skill. It also finds your `VOICE.md`, in your project's top folder or else in `~/.slop-scrub/`, and says whether it's approved.

**Requirements:** Bash 3.2 or newer, `jq`, the standard `grep`, `sed`, `awk` and `tr` commands, and this skill installed where your tool loads skills.

**Claude Code:** copy `hooks/inject-slop-scrub.sh` to `~/.claude/hooks/`, make it executable, and merge this into `~/.claude/settings.json`:

```json
{
  "hooks": {
    "UserPromptSubmit": [
      { "hooks": [{ "type": "command", "command": "bash \"$HOME/.claude/hooks/inject-slop-scrub.sh\"" }] }
    ]
  }
}
```

**Codex:** copy the same script to `${CODEX_HOME:-$HOME/.codex}/hooks/`, make it executable, merge this into `${CODEX_HOME:-$HOME/.codex}/hooks.json`, then trust it in `/hooks`:

```json
{
  "hooks": {
    "UserPromptSubmit": [
      { "hooks": [{ "type": "command", "command": "bash \"${CODEX_HOME:-$HOME/.codex}/hooks/inject-slop-scrub.sh\"" }] }
    ]
  }
}
```

**Check it:** from this repo's top folder, run:

```sh
jq -n '{prompt: "draft an email to my landlord", cwd: env.PWD}' \
  | bash hooks/inject-slop-scrub.sh | jq -r '.hookSpecificOutput.additionalContext'
```

You'll see two lines: the reminder, then where your voice file stands. Swap in `write a test for the parser` and it prints nothing, because that's a code ask. If something breaks, the hook writes one line to stderr and lets your prompt through.

The hook adds a reminder to the model's context, but it can't make the model follow it. In a count on 2026-11-30, a fresh agent given 20 plain writing asks loaded the skill on 17 with no hook and on 19 with it. That was one model and one run per ask.

**On every commit or pull request:** see [`examples/pre-commit-hook.sh`](../examples/pre-commit-hook.sh) or [`examples/github-actions.yml`](../examples/github-actions.yml) for how to force it to run there instead of waiting for the agent to remember.
