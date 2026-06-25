---
name: security-audit-reference
description: Reference library of per-language security checklists (web, Python, PHP, Go, Rust, Java, Kotlin, C#, Swift, React, Vue, Angular, Nuxt, TypeScript, Ruby, Perl, C++, Dart, ArkTS) plus a deep security guide covering AI-agent/MCP/prompt-injection threats. Use when performing a security audit, code review, or threat modeling to load the relevant language's hardening checklist before reviewing code.
metadata:
  type: reference
  source: https://github.com/affaan-m/ecc (MIT)
---

# Security Audit Reference

Curated security checklists imported from the ECC project, organized for use during security audits and code reviews.

## How to use

1. Identify the stack you are auditing.
2. Read the matching checklist in `references/` **before** reviewing the code, so you know what to look for.
3. For web apps, always also read `references/web.md` and `references/common.md`.
4. For anything involving AI agents, MCP servers, tools, or prompt handling, read `references/_the-security-guide.md` (covers the "lethal trifecta", MCP Top 10, tool poisoning, prompt-injection defenses, and real CVEs).

## Available checklists (`references/`)

| Stack | File |
|-------|------|
| Cross-cutting / generic | `common.md`, `web.md` |
| Python | `python.md` |
| PHP | `php.md` |
| Go | `golang.md` |
| Rust | `rust.md` |
| Java | `java.md` |
| Kotlin | `kotlin.md` |
| C# / .NET | `csharp.md` |
| C++ | `cpp.md` |
| Swift | `swift.md` |
| Ruby | `ruby.md` |
| Perl | `perl.md` |
| Dart / Flutter | `dart.md` |
| ArkTS / HarmonyOS | `arkts.md` |
| TypeScript | `typescript.md` |
| React | `react.md` |
| Vue | `vue.md` |
| Angular | `angular.md` |
| Nuxt | `nuxt.md` |
| **Deep guide (AI agents / MCP / prompt injection)** | `_the-security-guide.md` |

## Companion artifacts (installed alongside this skill)

- **Agents** (`~/.claude/agents/`): `security-reviewer` (OWASP Top 10, secrets, SSRF, injection), `code-reviewer`, `silent-failure-hunter`, plus per-language reviewers.
- **Commands** (`~/.claude/commands/`): `/security-scan`, `/code-review`, `/review-pr`, language-specific `/*-review`.
- **Skills**: `security-review`, `security-scan`, `security-bounty-hunter`, `repo-scan`, `agent-architecture-audit`, `production-audit`, `workspace-surface-audit`, and the per-framework `*-security` skills.
