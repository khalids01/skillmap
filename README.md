Skillmap (WIP)

Skillmap is a developer skill assessment and mapping platform for JavaScript / TypeScript.
It evaluates whether a developer is actually skilled at their claimed level, identifies knowledge gaps, and maps them to a clear competency level.

Interview-style questions are included, but the goal is broader than interviews:
truth-checking skills, depth, and completeness — similar to getcracked.io, but focused on JS/TS.

Built with Elixir, Phoenix, Ash Framework, PostgreSQL, and a lightweight Phoenix UI.

What Skillmap Does

Determines a developer’s real skill level

Detects missing fundamentals they should already know

Surfaces false confidence / shallow knowledge

Maps skills to levels (junior → mid → senior)

Core Capabilities (Planned)

Skill assessment for JS / TS (later: Python, Elixir)

Structured question sets:

fundamentals

advanced concepts

real-world edge cases

Practical tasks:

debugging

refactoring

API design

performance & correctness

Skill map output:

current level

weak vs strong areas

“you should already know this” flags

Optional interview-mode:

role-based question filtering

resume / job description alignment

Tech Stack

Elixir

Phoenix

Ash Framework

PostgreSQL

Mishka UI (or similar Phoenix component library)

Domain Model (Draft)

User

Assessment

SkillMap

Skill (topic, depth, expectations)

Question

Task

Attempt

Level (junior / mid / senior)

Local Setup
git clone <repo-url>
cd skillmap

mix deps.get
mix ecto.create
mix ecto.migrate
mix phx.server


Runs at http://localhost:4000

Roadmap

 JS/TS skill taxonomy

 Level definitions (expectations per level)

 Assessment engine (rules-first)

 Skill gap detection

 Interview-mode

 Python & Elixir tracks

Philosophy

Skillmap is not about “passing interviews.”
It’s about answering one question honestly:

Does this developer actually know what they think they know?