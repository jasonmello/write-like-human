# Write Like Human

[![License: GPL v3+](https://img.shields.io/badge/license-GPL--3.0--or--later-blue.svg)](LICENSE)

[Português](#português) · [Español](#español)

Write Like Human is an agent skill that rewrites AI-sounding text so it reads like the person who wrote it, without changing what it says. It works in Claude Code, Codex, and any other agent that reads `SKILL.md` skills.

It is a fork of [blader/humanizer](https://github.com/blader/humanizer) 3.1.0 by Siqi Chen. The pattern list comes from Wikipedia's [Signs of AI writing](https://en.wikipedia.org/wiki/Wikipedia:Signs_of_AI_writing).

The goal is better prose for human readers. Getting past AI detectors is not a goal.

## What this fork changes

Three rules, adapted from [conorbronsdon/avoid-ai-writing](https://github.com/conorbronsdon/avoid-ai-writing):

1. **Never add.** The rewrite keeps the opinions and reactions already in the text but adds none of its own: no invented experience ("in my experience"), no new stakes, no straw man, no staged candor, no dramatic dashes, no sentences chopped into fragments, and no number, name, or date the source does not give. A stock "human" voice is just another tell.
2. **Clean text comes back unchanged.** If no pattern justifies an edit, the skill returns the text as it was and says so. Every change in a rewrite must fix a marked tell or serve something the user asked for.
3. **Wordiness is not a tell.** Words like *utilize* and *in order to* get replaced when the plain word reads better, but they are reported as wordiness, never as evidence of AI.

## What it looks for

[SKILL.md](SKILL.md) lists 26 patterns in six groups, strongest first:

- **Staging instead of stating:** "It's not just X, it's Y", "Let that sink in.", "At its core...", "Here's the thing.", answering objections nobody raised.
- **Rhythm by rule:** forced triads, repeated openings, dashes everywhere, stacked qualifiers.
- **Inflation and borrowed authority:** "pivotal moment", "experts believe", sales language, "serves as" instead of "is".
- **Formatting by rule:** bold labels on every item, title case and emoji in headings.
- **Leftovers from the chat:** "Great question!", "I hope this helps!", knowledge-cutoff disclaimers.
- **Writing for the wrong reader:** a reply that re-explains what the reader already knows before getting to the point.

The first five patterns justify an edit on one sighting. Weaker ones count only when several appear together.

## Installation

With the [Skills CLI](https://skills.sh):

```bash
npx skills add jasonmello/write-like-human --global --agent claude-code
```

Use `--agent codex` for Codex or `--agent '*'` for every supported agent. Leave off `--global` to install it only in the current project.

By hand, clone the repository into your agent's skill folder. For Claude Code:

```bash
git clone https://github.com/jasonmello/write-like-human ~/.claude/skills/write-like-human
```

For Claude.ai or Claude Desktop, download the repository as a ZIP and upload it as a skill in Settings.

## Usage

```
/write-like-human

[paste your text]
```

Or ask in plain language: "Rewrite this so it doesn't sound like AI: ...". To edit a file in place, give its path: "Fix the AI tells in docs/launch-post.md".

To match your voice, paste two or three paragraphs of your own writing first. The skill follows their sentence length, word choice, and punctuation, including dashes if you use them.

## Limits

The rules are written for English. The structural patterns (contrasts, closers, triads, inflation) also show up in other languages, but the word lists do not transfer.

## License

[GPL-3.0-or-later](LICENSE). The original humanizer text remains under the MIT License; its copyright notice and the other credits are in [NOTICE](NOTICE), which redistributions must keep.

## Português

Write Like Human é uma skill para agentes de IA (Claude Code, Codex e outros) que reescreve texto com cara de IA para soar como quem escreveu, sem mudar o que ele diz. Ela procura 26 padrões, como "não é X, é Y", frases de efeito no fim do parágrafo, listas de três por hábito, travessões em excesso e elogios inflados. Não acrescenta opiniões nem fatos que o texto não tinha, e devolve sem mudança o texto que já está bom. As regras são escritas para inglês.

Para instalar no Claude Code: `npx skills add jasonmello/write-like-human --global --agent claude-code`. É um fork do [humanizer](https://github.com/blader/humanizer), sob licença GPL-3.0-or-later.

## Español

Write Like Human es una skill para agentes de IA (Claude Code, Codex y otros) que reescribe texto que suena a IA para que suene como quien lo escribió, sin cambiar lo que dice. Busca 26 patrones, como "no es X, es Y", frases de cierre efectistas, listas de tres por costumbre, guiones en exceso y afirmaciones infladas. No añade opiniones ni datos que el texto no tenía, y devuelve sin cambios el texto que ya está bien. Las reglas están escritas para inglés.

Para instalar en Claude Code: `npx skills add jasonmello/write-like-human --global --agent claude-code`. Es un fork de [humanizer](https://github.com/blader/humanizer), con licencia GPL-3.0-or-later.
