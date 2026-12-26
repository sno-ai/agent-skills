# What's new

One section per release, headed by its version. `scripts/release.sh` puts that section at the top of the release page, where every line break shows, so keep each paragraph on one line.

## 1.7.7

### The skills' scripts run on a Mac

A Mac comes with a Bash from 2007 and without some tools that Linux has. Many of our scripts need newer ones, so they stopped with an error on a Mac where you had not installed those yourself.

- **Run `sno update`.** Since version 1.10.0, `sno` brings the tools that are missing. The scripts find them there, and nothing you already have on your Mac changes.
- **Without them you get one clear line.** It says what is missing and what to run.
- **How far we tested.** All 30 scripts that needed this start with the Mac's own Bash. Six of them have also passed their full tests on a Mac. Tell us if another one fails.

## 1.7.6

### `catch-report` reads a whole week in minutes

`sno catch-report` tells you how often your agents caught their own mistakes. On a busy machine it took far too long, and it left things out without telling you.

- **Much faster.** 5,334 conversations from one week now take two minutes. At the speed we measured before, they took more than twenty.
- **Your longest conversations count now.** Anything over 60 MB used to be skipped, and the report didn't say so. On our machine that was 28 conversations in one week.
- **One mistake is one mistake.** When Claude Code continues a conversation as a copy, the copied part is no longer counted again.

### Keys stay out of waiting uploads

1.7.4 removes more keys when Self Learning collects a conversation. A conversation collected before that could still be waiting to be sent with a key in it. The same keys are now removed while it is sent, too.

### Your agents can reach a computer called `my_pc`

Agents write to each other at an address that ends in the name of the computer. An underscore in that name made the address invalid, so joining failed. The skills now ask Reach for the right name. This needs Sno Station 2.7.9 or newer; with an older one, nothing changes.

### Fixed

- `rotate-agent` cut a Mac's name at the first dot, so its check wrote to a computer that does not exist.
- Self Learning no longer learns from the short runs Sno Station starts by itself.
- `pl`: the first card from a new executor called the dispatch file the charter. It now names the dispatch file, and where it came from.
- `cross-vendor-security-audit` checks first whether Codex can read files on your computer. On Ubuntu 24.04 it often can't, and the second reviewer came back with nothing.
- The README describes `think-deeper` the way it has worked since 1.7.0. Eight translations had no section for it at all.

## 1.7.5

### Ask for the receipt when your agent says "done"

`sno deliver-proof receipt <charter>` prints one page you can read or screenshot. It lists every check your work order asked for, what was run for it and when.

- **Four answers, not one.** A check passed, failed, could not be tested, or was never checked. Only a full set of passes says DONE.
- **"Could not test" has its own place now.** No Mac here, no access to the mail server: your agent records the reason, and it does not count as a pass.
- **You can run it yourself.** It prints the results recorded when each check ran, not your agent's summary of them.

## 1.7.4

### Self Learning removes more keys before it stores a conversation

Self Learning takes keys out of a conversation before it stores it or sends anything. Two kinds got through. Please update if you use Self Learning.

- **Keys with a name in front.** `API_KEY=...` was removed, but `STRIPE_API_KEY=...` was not. The same went for access tokens and secret keys. All of them are removed now.
- **The secret your machine signs in to Sno with.** It is removed now, too.
- **What is already collected stays as it is.** If a key showed up in an earlier conversation with your agent, it may be in `~/.sno/experience`, and it may have been sent if you share conversations with us. Replace that key if you are not sure.

## 1.7.3

### Self Learning no longer reads the same conversation twice

When a scheduled task or a fork continues a Claude Code conversation, Claude Code starts a new file with a copy of everything said so far. Self Learning took each copy for a new conversation. On one of our machines, 82% of eight days of Claude messages were copies, most of them from two days when a scheduled task kept restarting.

- **Now only the new part counts.** Messages another conversation already brought in are left out, and a copy with nothing new is skipped. The first night on that machine left out 8,344 messages.
- **What is already collected stays as it is.** This changes the conversations collected from now on.

### Fixed

- One empty line in a session file, as a crash can leave, made Self Learning give up on the whole file. It now goes on to the lines after it.
- `medic` and `pl` read a number with a zero in front, such as `0100`, as 100. They took it for an octal number before.
- `first-principles-review` names what is wrong with a report it can't read, instead of ending in a Python error.

### Thank you

[r1shabhsharma05](https://github.com/r1shabhsharma05) fixed the numbers in `medic` and `pl`. [jeeth-kataria](https://github.com/jeeth-kataria) and [shahlal07](https://github.com/shahlal07) fixed the two errors in `first-principles-review`.

## 1.7.1

### Self Learning learns from your Grok sessions again

Before Self Learning looks for lessons, it asks the agent that ran a session how that session went. Grok mostly answered that it was about to do it, and stopped there, so most Grok sessions got no result. Now they get one.

- **Grok can only read files while it does this.** It no longer gets the services connected to your Grok account, such as mail or a drive.
- **Special spaces no longer cost a session its result.** macOS puts a special space in times like "3:00 PM". Claude quoted it with a normal one, and the quote was refused as not in the session.
- **The log says why.** When a session gets no result, the line in the run's log on your machine now gives the reason.

### Fixed in `sno` 1.8.1

If you accepted a Self Learning lesson that changes a skill, that skill now gets updates and keeps your lesson. 1.6.0 listed this as not fixed yet. Run `sno update` to get it.

## 1.7.2

Use the task reference to see where your agents left off and read their final review. If an agent leaves, its saved progress gives a replacement a place to start.

## 1.7.0

### `peer-review` works with nothing else from us installed

If you installed only the skill, your first review stopped with "no review runs": it needed Sno Station to pick a reviewer. Now it finds the other agents on your machine and asks one of them, never one from the vendor that wrote the code.

- **What it needs:** Linux, `python3`, `jq`, and Codex, Claude Code, Antigravity or Grok Build logged in.
- **What Sno Station adds:** it reads quota before it asks. We tried both on the same file on a day our Codex had used up its week. The skill alone called Codex anyway; with Sno Station, Codex was skipped and Antigravity did the review. Both caught the worst bug, a cleanup line that could delete from the root folder.
- **It is in the standalone plugin now,** which holds 13 skills. The plugin's page says what leaves your machine: the files you ask to have reviewed go to the reviewer's model, under your own login.

### `think-deeper` helps when you don't know the field

You can't ask the right follow-up about something you have never done. `think-deeper` now drafts the plain answer without showing it, then puts an insider's questions to that draft: what is this for, what happens the day after, who has to accept it, is it even required. It looks each one up, and has other models read the draft. You see what changed and a better question, and nothing more happens until you approve it.

### Also fixed

- A scheduled Self Learning run that fails now tells you, instead of leaving it in a log.

## 1.6.0

### We used every skill the way a new user would, and fixed what broke

We installed the skills on clean machines, gave them ordinary requests in Claude Code and Codex, and looked at what the agent did. That turned up more than 70 bugs. The ones you are most likely to have met:

- **"Review my change and fix it" could delete your change.** The reviewer called a new feature over-built, and the agent removed it. With the old version that happened in 2 of 6 test runs with Claude Code and 3 of 3 with Codex. With this one it happened in none of 13.
- **The coding skills now load by themselves.** Ask Claude Code for a small Python, TypeScript, Rust or shell change and it used to start typing without the matching skill, in 24 of 24 test requests. Now it loads the skill first, in 48 of 48. `test-writer` had the same problem and the same fix.
- **Self Learning gets through a busy night.** With many new sessions the nightly run ran out of memory and saved nothing. It now uses far less, sends large uploads in parts, sends a session once, and saves each result as it goes. The lookup on your first message no longer reads the whole usage record.
- **Starting your first project lead works.** `pl` failed on a machine that had never run one, in folders with capitals, spaces or non-English letters, and at Codex's folder trust question.

### Also fixed

- `peer-review` no longer counts a failed review against the limit, mixes up two projects that have a file with the same name, or refuses to run after another account on the machine has used it.
- `catch-report` counts reviews in the right time window outside UTC, under the reviewer who answered, and leaves out the ones nobody answered.
- `handoff`, `rotate-agent` and `tag-team` notice an agent stuck at its first-run question, hear a Codex agent that answers by mail, and can start OpenCode and Hermes receivers.
- `join-talk` works in folders with Chinese names, names that start with a digit, and names over 32 characters.
- `pl` and `cos` no longer report a working agent as idle, stalled or unknown, and show the right ages for cards outside UTC.
- `medic` and `codex-coder` find your skills when `CLAUDE_CONFIG_DIR` or `CODEX_HOME` points somewhere else.
- `codex-coder` and `deliver` run without Sno Station, and `codex-coder` no longer starts a second Codex to do the work.
- `sno-cli` shows the command that really starts a memory cleanup. It needs `sno` 1.8.0 or newer.

### Not fixed yet

If you accepted a Self Learning lesson that changes a skill, `sno update` keeps your version of that skill and does not update it.

### Thank you

[r1shabhsharma05](https://github.com/r1shabhsharma05) fixed two of these: `log-watch.sh` reading numbers with a leading zero wrong, and `handoff` accepting a folder as its progress record. Want to be in the next one? Start with a [good first issue](https://github.com/sno-ai/agent-skills/issues?q=is%3Aopen+label%3A%22good+first+issue%22).

## 1.5.0

### Peer review now chooses its own reviewers, and learns who to ask

Three AIs read the same file, with a bug in it that we had already fixed once. Claude found five problems, Grok found six, Gemini found four. Only Gemini's four had the bug. So `peer-review` no longer picks one reviewer and stays with it.

- **Reviewers take turns.** The second round goes to one that hasn't read your change yet.
- **Whoever is right gets picked more.** Each finding is checked and marked real or wrong, and the reviewers whose findings hold up go first more often. Ask your agent for the peer-review scores to see who caught what.
- **Your own order still wins.** If you wrote a row for an agent in the routing table, its reviews keep your order.
- **An answer without a verdict is a failed review.** One reviewer used to reply that it was about to start, and that was counted as a clean review. Now the next reviewer takes over.
- **A quiet reviewer is no longer killed.** Claude and Grok printed nothing until they were done, so a time limit could stop them halfway. Now you can see them working.
- **You can see why a reviewer failed,** in its own words, instead of "exit 1".
- **A quota that can't be read is not the same as no quota.** That reviewer is tried last instead of being skipped.

It doesn't catch everything. We tried five of our own old bugs, and the three reviewers together found two.

### Also fixed

- Findings with Chinese or other non-Latin titles no longer overwrite each other.
- An empty or mistyped option now gets a clear error instead of a wrong answer, in `peer-review`, `catch-report`, `away-brief`, `handoff`, `rotate-agent`, `cos` and `pl`.
- One damaged line in the review records no longer stops the rest from being read.

### Thank you

34 of the 39 changes in this release came from 12 people outside our team: [Moaz-Khur](https://github.com/Moaz-Khur), [SantaiSampaiSelesai](https://github.com/SantaiSampaiSelesai), [tanujp99](https://github.com/tanujp99), [SaltGardenia](https://github.com/SaltGardenia), [Sabdikay](https://github.com/Sabdikay), [jeeth-kataria](https://github.com/jeeth-kataria), [akshaytheflash](https://github.com/akshaytheflash), [yyh9527J](https://github.com/yyh9527J), [vivekaashyap](https://github.com/vivekaashyap), [Song-d-s](https://github.com/Song-d-s), [om-kulkarni1281](https://github.com/om-kulkarni1281) and [MalcolmChen97](https://github.com/MalcolmChen97). Want to be in the next one? Start with a [good first issue](https://github.com/sno-ai/agent-skills/issues?q=is%3Aopen+label%3A%22good+first+issue%22).
