# 🧰 Mes skills Claude Code

Bibliothèque perso de **21 skills** (sources : Anthropic officiel, Trail of Bits, jthack).
Pour les récupérer sur n'importe quelle machine, une seule commande suffit.

## Installation rapide (recommandé)

```bash
curl -fsSL https://raw.githubusercontent.com/romaintoso78/claude-skills/main/remote-install.sh | bash
```

Ça copie tous les skills dans `~/.claude/skills/`. Relance la commande quand tu veux mettre à jour.

## Ou via Claude Code

Dis simplement à ton Claude Code :

> Clone `https://github.com/romaintoso78/claude-skills` et copie le contenu de son dossier `skills/` dans `~/.claude/skills/`.

## Ou en clonant à la main

```bash
git clone https://github.com/romaintoso78/claude-skills.git
cd claude-skills && bash install.sh
```

## Contenu

| Domaine | Skills |
|---|---|
| 🔐 Sécurité | semgrep, codeql, variant-analysis, insecure-defaults, supply-chain-risk-auditor, c-review, yara-rule-authoring, second-opinion, ffuf-web-fuzzing |
| 🤖 LLM / création | mcp-builder, claude-api, skill-creator |
| 💻 Dev | webapp-testing, frontend-design, web-artifacts-builder, gh-cli, modern-python |
| 📄 Docs | pdf, docx, pptx, xlsx |

> ⚠️ Les skills sécu (semgrep, codeql, ffuf…) se chargent sans rien, mais pour
> tourner pour de vrai il faut les binaires installés (`brew install semgrep ffuf`, etc.).
