# What's new

One section per release, headed by its version. `scripts/release.sh` puts that section at the top of the release page, where every line break shows, so keep each paragraph on one line.

## 1.7.13

### Fixed

- `rem-reflect`: when an agent cannot label a conversation, the nightly log now gives the real reason, such as a usage limit that is used up. It gave an unrelated warning, or no reason at all.
- `rem-reflect`: an agent that does not answer its health check in time no longer ends the whole nightly run. Its conversations are kept without a label.

## 1.7.12

### Fixed

- `rem-reflect`: an order that quotes a tag such as `<command-name>` is kept whole in the progress record. It was cut down to the quoted name.
- `rem-reflect`: an order that begins with "Caveat:", with "# AGENTS.md" or with pasted program output is kept too. It was left out of the record.

## 1.7.11

### Fixed

- `rem-reflect`: a conversation you keep out of Self Learning stays out of progress records too, also when a timed task continues it. Progress records are filled from conversations since 1.7.10, and only together with Sno Station 2.7.17.

## 1.7.10

### An agent that is cut off leaves a record another agent can finish from

An agent that was killed, ran out of quota or sat in a closed laptop used to leave an empty progress record, because every line in it depended on the agent remembering to write it.

- **The record is filled from the conversation.** It holds your order, what the agent did, the files it changed and its last step. Hand it to another agent and say: finish this.
- **It works for seven agents.** Claude Code, Codex, Cursor, Gemini CLI, Antigravity, Grok Build and OpenCode.
- **It needs the next Sno Station release, 2.7.17.** That release updates the records once a minute. Until you have it, records are written as before. A computer without user services, such as a container, does not run that update.
- **It stays on your computer.** The records are files under `~/.sno/station/handoff`. Passwords, keys and tokens that it recognises are taken out before anything is written, and what you or the agent wrote in a record stays as it is.

### Fixed

- `handoff`: a progress record is quick and short in a project with thousands of new files. One with 11,000 of them took 28 seconds; the record now lists the 200 files that matter most and says how many it leaves out.
- `handoff`: a progress record no longer loses text when one of its marks is deleted.
- `cos`, `peer-review`, `away-brief` and `catch-report`: a start date in the future, or one that cannot exist, was answered with "nothing happened". It is refused now. Fixed by [@AtiaAbk](https://github.com/AtiaAbk), [@tj10987](https://github.com/tj10987), [@shazamcodes64](https://github.com/shazamcodes64), [@belsopky](https://github.com/belsopky) and [@hdphuc201](https://github.com/hdphuc201).
- `peer-review`: a review that failed inside the time window was missed when it had started before the window. Fixed by [@r1shabhsharma05](https://github.com/r1shabhsharma05).
- `deliver`: a check whose file name holds a `|` lost its proof. Fixed by [@r1shabhsharma05](https://github.com/r1shabhsharma05).
- `pl`: five checks gave a wrong answer or an unclear error for linked folders, damaged text, very large numbers, an unusable events file or an empty option. Fixed by [@r1shabhsharma05](https://github.com/r1shabhsharma05) and [@AyushX1602](https://github.com/AyushX1602).
- `pl`: a file name with a double quote counted as outside the folder an agent may change. Fixed by [@AyushX1602](https://github.com/AyushX1602).
- `pl`: the task list stopped with a Python error on a damaged line or an impossible number of days. Fixed by [@AtiaAbk](https://github.com/AtiaAbk) and [@AyushX1602](https://github.com/AyushX1602).
- `cos`: a search for running programs with a blank text answered for unrelated programs. Fixed by [@AyushX1602](https://github.com/AyushX1602).
- Release checks: private names inside binary files are found, and a skill with a quoted name is no longer left out of a build. Fixed by [@r1shabhsharma05](https://github.com/r1shabhsharma05).
- README: it says which 13 skills work without Sno Station, and the `test-writer` lab explains what to do behind a proxy. By [@gustavolima007](https://github.com/gustavolima007) and [@tj10987](https://github.com/tj10987).

## 1.7.9

### Self Learning starts with your newest night

Self Learning sends the conversations of a night to the cloud, and one night has a limited time for it. It used to send the oldest saved night first. If a few nights had piled up, what you did today waited behind them for days.

- **The newest night goes first.** Older nights follow when there is time left.
- **An upload cut off halfway goes first, once.** The part that was already judged is not paid for again.
- **What you mark to leave out stays out.** A conversation marked "drop" after its night was saved is no longer sent.
- **How it went on our machine.** The first night with this order sent all of that night's conversations and brought 127 new lessons. The two nights before it brought none.

### Fixed

- `pl`: a file renamed out of an agent's allowed folder passed the check on what that agent may change. Fixed by [@r1shabhsharma05](https://github.com/r1shabhsharma05).
- `pl` and `peer-review`: a number written with a zero in front, such as `08`, was refused or read as a different number. Fixed by [@r1shabhsharma05](https://github.com/r1shabhsharma05).
- `pl`: one odd line in a state file ended two checks with a Python error. Fixed by [@Musharraf-nawaz](https://github.com/Musharraf-nawaz) and [@AyushX1602](https://github.com/AyushX1602).
- `pl`: the task list gives one clear line when `TODO_STALE_DAYS` is not a whole number. Fixed by [@AyushX1602](https://github.com/AyushX1602).
- `pl`: a task or a note with the text `help` is saved. It used to print the usage and write nothing. Fixed by [@GrampHoang](https://github.com/GrampHoang).
- `pl`: an empty `--arg` is refused when you ask whether a script is running. It used to answer for a different run. Fixed by [@PhaNtoM-GHosT-11101](https://github.com/PhaNtoM-GHosT-11101).
- `deliver`: a check with a blank description no longer counts as proven. Fixed by [@GrampHoang](https://github.com/GrampHoang).

## 1.7.8

### `think-deeper` now questions its final answer too

`think-deeper` pressed its first draft hard, showed you a better question, and waited. Then you approved, and the answer you got had not been pressed at all. "How far does this get me?" and "What do I give up?" were left for you to ask.

- **The answer tells you its limits.** It goes through the same follow-ups first. If it won't get you all the way, the first sentence says so. You also read what you give up, and what would make it wrong.
- **It stays short.** In one of our tests, the approved answer had grown to 9,000 characters of conditions. The same case now takes about 1,800, with the finished letter in it.
- **It may say what insiders simply know.** It used to drop a point it had no link for, even when that point decided the matter. Now it says it and marks it as its own judgment.
- **A question stays a question.** Ask for advice and you get advice. It doesn't start doing things on your accounts or in your files.
- **What you asked for stays in.** The better question keeps every part of yours. If one part would work against your goal, it comes out, and a line tells you.
- **Reply however you like.** Approve, strike lines, ask something back, add a fact, or say you want your original question answered. A new fact no longer counts as approval.
- **Say "deeper" after any answer.** With no question of its own, it now works on the answer you just got.

It helps most in a field you don't know. For something you know well, just ask: a plain answer is quicker. With small free models, a part of your question can still go missing, so read the better question before you approve it.

### Test what happens when the reply gets lost

Your code sends a request, the server does the work, and the answer never arrives. Does your retry do the work twice? `test-writer` now comes with a small lab that plays this out, so your agent can test it. Written by [@tj10987](https://github.com/tj10987).

### Fixed

- `pl`: a card tagged `#08` or `#09` broke the check that stops a third attempt, because Bash read the number as octal. Fixed by [@r1shabhsharma05](https://github.com/r1shabhsharma05).
- Self Learning's nightly log gives old versions as one total, not one line each. On our machine, those were 13,800 of 14,115 lines.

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
