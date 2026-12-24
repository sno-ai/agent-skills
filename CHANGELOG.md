# What's new

One section per release, headed by its version. `scripts/release.sh` puts that section at the top of the release page, where every line break shows, so keep each paragraph on one line.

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
