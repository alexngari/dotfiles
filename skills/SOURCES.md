# Skill sources

Every skill in this folder comes from someone else's open-source repo. Each was copied unchanged at a pinned commit, and each keeps its original MIT `LICENSE` file. This page records where each skill came from and how to update it.

## Summary

| Skill | Author | Upstream repo | Upstream path | Pinned commit | License |
| --- | --- | --- | --- | --- | --- |
| `grill-me` | Matt Pocock | [mattpocock/skills](https://github.com/mattpocock/skills) | `skills/productivity/grill-me/` | [`fe3b143`](https://github.com/mattpocock/skills/tree/fe3b143d813e0d9f0b22531e4e4c5f239745d643/skills/productivity/grill-me) | MIT |
| `grilling` | Matt Pocock | [mattpocock/skills](https://github.com/mattpocock/skills) | `skills/productivity/grilling/` | [`fe3b143`](https://github.com/mattpocock/skills/tree/fe3b143d813e0d9f0b22531e4e4c5f239745d643/skills/productivity/grilling) | MIT |
| `unslop` | Lauren Tan | [cursor/plugins](https://github.com/cursor/plugins) | `pstack/skills/unslop/` | [`43fc4fd`](https://github.com/cursor/plugins/tree/43fc4fd50d73f4f32cca95cf8563a4c7b24b80c9/pstack/skills/unslop) | MIT |

## grill-me and grilling

Both skills come from Matt Pocock's `mattpocock/skills` repo. They're needed as a pair:

- **`grill-me`** is the entry point you invoke yourself. Its frontmatter sets `disable-model-invocation: true`, so the agent won't trigger it on its own. Its body only hands off to the `grilling` skill.
- **`grilling`** holds the actual instructions. The agent interviews you in rounds about a plan or design, gives a recommended answer to each question, and keeps going until every open decision is settled.

Each folder includes an `agents/openai.yaml` from upstream. It holds display metadata for OpenAI/Codex-style agents and is left unchanged.

The upstream repo also has `grill-with-docs` (`skills/engineering/`), a variant of this skill that isn't vendored here.

## unslop

`unslop` removes the patterns that make text read as AI-written. It is **not** in Matt Pocock's repo. It comes from Lauren Tan's `pstack` plugin, published in Cursor's `cursor/plugins` repo. A docs commit in `mattpocock/skills` ([`dfe7549`](https://github.com/mattpocock/skills/commit/dfe75499f43eb453375adff6c5dce61e58569543)) says it applied "the unslop rules (cursor/plugins pstack)", which is how it gets linked to him.

`cursor/plugins` has two identical copies, at `pstack/skills/unslop/` and `harness/pstack/claude-code/skills/unslop/` (same git blob). The copy here comes from `pstack/skills/unslop/`. Like `grill-me`, it sets `disable-model-invocation: true`.

## Updating a skill

To update a vendored skill, recopy it from upstream rather than editing it here. That way, the pinned commit in this file stays the honest record of where the skill came from.

```sh
# grill-me / grilling
git clone --depth 1 https://github.com/mattpocock/skills /tmp/mp-skills
cp -R /tmp/mp-skills/skills/productivity/grill-me/. skills/grill-me/
cp -R /tmp/mp-skills/skills/productivity/grilling/. skills/grilling/
git -C /tmp/mp-skills rev-parse HEAD   # new pinned commit

# unslop
gh api repos/cursor/plugins/contents/pstack/skills/unslop/SKILL.md \
  -H 'Accept: application/vnd.github.raw' > skills/unslop/SKILL.md
gh api repos/cursor/plugins/commits/HEAD --jq .sha   # new pinned commit
```

Then update the commit links in this file and in the README. If you edit a skill locally after that, say so in its row above, since it will no longer match upstream.
