# Write Like Human: agent map

An agent skill that removes AI writing patterns from prose. Fork of blader/humanizer 3.1.0.

## Where things are

- `SKILL.md`: the skill itself (frontmatter, workflow, 26 patterns). This is the product.
- `README.md`: public docs, install commands, short Portuguese and Spanish sections.
- `NOTICE`: copyright and third-party credits, including the original MIT notice. Never remove it.
- `CHANGELOG.md`: versions. The version also lives in `SKILL.md` frontmatter (`metadata.version`).
- `scripts/check.sh`: the CI check.

## Commands

- `bash scripts/check.sh`: checks frontmatter, required files, and that every relative Markdown link points to an existing file.

## Rules

- Everything in English, except the Portuguese and Spanish README sections.
- Prose follows the skill's own rules: no em dashes, no padding.
- A release bumps `metadata.version` in `SKILL.md` and adds a `CHANGELOG.md` entry in the same PR.
- Keep the pattern numbers (§1 to §26) stable; the text cross-references them.

## Not verified

- The `npx skills add jasonmello/write-like-human` install path.
- The rules have not been tested against an eval set.
