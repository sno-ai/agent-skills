# What's new

One section per release, headed by its version. `scripts/release.sh` puts that section at the top of the release page, where every line break shows, so keep each paragraph on one line.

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
