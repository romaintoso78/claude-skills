# 🧰 Mes outils Claude Code — kit audit de sécurité

Bibliothèque perso pour Claude Code : **skills**, **agents** et **commandes**, orientée
audit de sécurité et revue de code.
Sources : Anthropic officiel, Trail of Bits, jthack, et [ECC](https://github.com/affaan-m/ecc) (MIT).

> 📖 **[GUIDE.md](GUIDE.md) — mode d'emploi complet** : comment utiliser skills/agents/commands, le workflow d'audit étape par étape, et des prompts prêts à l'emploi. À lire par toi **et** par ton Claude Code.

## Installation rapide (recommandé)

```bash
curl -fsSL https://raw.githubusercontent.com/romaintoso78/claude-skills/main/remote-install.sh | bash
```

Ça copie **skills**, **agents** et **commands** dans `~/.claude/`. Relance la commande pour mettre à jour.
> Redémarre Claude Code après l'install pour que les agents & commandes soient pris en compte.

## Ou en clonant à la main

```bash
git clone https://github.com/romaintoso78/claude-skills.git
cd claude-skills && bash install.sh
```

## Contenu

### 📁 `skills/` — connaissances & checklists
| Domaine | Skills |
|---|---|
| 🔐 Sécu (outils) | semgrep, codeql, variant-analysis, insecure-defaults, supply-chain-risk-auditor, c-review, yara-rule-authoring, second-opinion, ffuf-web-fuzzing |
| 🔐 Sécu (ECC) | security-review, security-scan, security-bounty-hunter, safety-guard, django-security, laravel-security, springboot-security, quarkus-security, perl-security, defi-amm-security, llm-trading-agent-security, hipaa-compliance, healthcare-phi-compliance |
| 🔍 Audit | **security-audit-reference** (21 checklists sécu par langage + guide), repo-scan, agent-architecture-audit, production-audit, workspace-surface-audit |
| 🤖 LLM / création | mcp-builder, claude-api, skill-creator |
| 💻 Dev | webapp-testing, frontend-design, web-artifacts-builder, gh-cli, modern-python |
| 📄 Docs | pdf, docx, pptx, xlsx |

### 🤖 `agents/` — sous-agents de revue
`security-reviewer` (OWASP Top 10, secrets, SSRF, injection), `code-reviewer`,
`silent-failure-hunter`, `code-explorer` + reviewers par stack (python, php, go, rust,
react, vue, typescript, java, kotlin, c#, swift, c++, fastapi, flutter, django,
database, network-config, healthcare, mle…).

### ⌨️ `commands/` — slash commands
`/security-scan`, `/code-review`, `/review-pr`, `/harness-audit`,
et les revues par langage (`/python-review`, `/go-review`, `/rust-review`,
`/react-review`, `/vue-review`, `/cpp-review`, `/fastapi-review`, `/flutter-review`,
`/kotlin-review`, `/epic-review`).

## Notes

- Les skills/agents se chargent sans rien installer, mais certains outils
  nécessitent des binaires : `brew install semgrep ffuf`, `npm i -g ecc-agentshield`
  (pour `security-scan`), etc.
- Pour lancer un audit : demande à Claude de **lire la checklist du bon langage**
  dans `security-audit-reference/references/` puis d'utiliser l'agent `security-reviewer`.
