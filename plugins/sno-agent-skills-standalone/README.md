# Sno Agent Skills (standalone)

Thirteen skills from [Sno Agent Skills](https://github.com/sno-ai/agent-skills) that work on their
own: no Sno Station programs, no hooks, and no Sno account.

- **peer-review**: have an agent from another vendor review your code, plan or document in a fresh session. Needs Linux, `python3`, `jq`, and Codex, Claude Code, Antigravity or Grok Build installed and logged in, from a vendor other than the one that wrote the work.
- **less-is-more**: write the least code that works, and cut what an agent over-built.
- **owner-intent-audit**: check plans, tests or code against what the owner actually asked for.
- **agentic-walkthrough**: prove that a reported run caused its real effect, one observable per step.
- **first-principles-review**: challenge a product idea or design before it becomes code. Runs only when you name it.
- **e2e-environment-preflight**: check the services, hosts and endpoints an end-to-end run needs, before it starts.
- **e2e-red-triage**: decide whether one failed end-to-end test is a product defect or an environment fault.
- **charter**: write or review the brief that tells an executor what to deliver and how success is proven.
- **shellscript-coder**, **ts-coder**, **python-coder**, **rust-coder**: write production Shell, TypeScript, Python or Rust that fits the repository, stays small, and is checked with the repository's own commands.
- **test-writer**: write tests that exercise the real code, can fail when it is wrong, and run only what changed.

## What the plugin runs

The skills are instructions for your agent. They read and write files in your project and run shell commands
there, the same way your agent already does when you ask. `peer-review` includes the scripts that run a review
and record its findings. `first-principles-review` includes two local Python scripts that extract and check its
report. Each skill also ships a self-test under `scripts/selftest/`.
Nothing in this plugin installs packages.

`peer-review` is the one skill that sends data out. It gives the files you ask it to review to another
vendor's agent on your machine, which sends them to that vendor's model under your own login. It keeps the
reports on your machine. When Sno Station is also installed, a record of each review (project, agents,
number of findings, duration) also goes to its `sno observe` command. The other twelve skills send your
files nowhere; `e2e-environment-preflight` contacts only the services and hosts your own tests need.

The full set of skills, most of which work with Sno Station, is in the
[`sno-agent-skills` plugin](https://github.com/sno-ai/agent-skills#install-as-a-plugin).

Licensed under the Apache License, Version 2.0.
