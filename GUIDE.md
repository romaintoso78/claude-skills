# 📖 Guide d'utilisation — Kit d'audit de sécurité Claude Code

> **Double usage :** ce guide sert à **toi (l'humain)** pour apprendre, ET à **ton Claude Code** pour savoir quoi faire. Si tu es un agent Claude Code qui lit ce fichier : tu disposes des skills, agents et commands installés dans `~/.claude/`. Utilise-les proactivement selon les workflows ci-dessous. **Ne teste jamais une cible sans que l'utilisateur ait confirmé le périmètre et l'autorisation.**

---

## 1. Les 3 types d'outils

| Type | Rôle | Activation | Emplacement |
|------|------|-----------|-------------|
| **Skills** | Connaissances + checklists | Auto (chargé quand pertinent) ou `/nom` | `~/.claude/skills/` |
| **Commands** | Actions toutes faites | `/nom` tapé dans le chat | `~/.claude/commands/` |
| **Agents** | Spécialistes lancés en sous-tâche | « utilise l'agent X » | `~/.claude/agents/` |

**Règle simple :** parle en langage naturel (« audit ce site », « review ce code Go »), l'agent choisit les bons outils. Les slash commands sont des raccourcis pour aller vite.

---

## 2. Commands (slash) — les plus directes

| Commande | Effet |
|----------|-------|
| `/security-scan` | Scanne la config `.claude/` avec AgentShield (secrets, permissions, hooks, MCP) |
| `/code-review` | Review sécu + qualité du diff/code courant |
| `/review-pr` | Review complète d'une Pull Request |
| `/python-review` `/go-review` `/rust-review` `/react-review` `/vue-review` `/cpp-review` `/fastapi-review` `/flutter-review` `/kotlin-review` | Review spécialisée par techno |
| `/harness-audit` | Audit de la config / du repo |
| `/epic-review` | Marqueur de revue d'epic |

---

## 3. Agents — les spécialistes

On les invoque en langage naturel : *« lance l'agent `security-reviewer` sur ce dossier »*.

**Le plus important :**
- **`security-reviewer`** → secrets en dur, injections (SQLi/XSS/SSRF), crypto faible, OWASP Top 10. À lancer après toute écriture de code touchant l'auth, les entrées utilisateur, les API, les données sensibles.
- **`silent-failure-hunter`** → erreurs avalées, fallbacks dangereux, exceptions non propagées.
- **`code-explorer`** → cartographie un codebase inconnu (recon avant audit).
- **`code-reviewer`** → review généraliste qualité/sécu.

**Par techno :** `python-reviewer`, `go-reviewer`, `php-reviewer`, `rust-reviewer`, `react-reviewer`, `vue-reviewer`, `typescript-reviewer`, `java-reviewer`, `kotlin-reviewer`, `csharp-reviewer`, `swift-reviewer`, `cpp-reviewer`, `fastapi-reviewer`, `flutter-reviewer`, `django-reviewer`, `database-reviewer`, `network-config-reviewer`, `healthcare-reviewer`, `mle-reviewer`, `fsharp-reviewer`.

> 💡 On peut lancer **plusieurs agents en parallèle** : « review ce projet avec security-reviewer ET go-reviewer ».

---

## 4. Skills clés

| Skill | Quand l'utiliser |
|-------|------------------|
| **`security-audit-reference`** ⭐ | **Avant** de reviewer du code : charge la checklist sécu du bon langage. Contient 21 checklists (`references/<langage>.md` : web, python, php, golang, rust, java, react, vue, etc.) + `_the-security-guide.md` (lethal trifecta, OWASP MCP Top 10, prompt injection, CVE). |
| `security-review` | Garde-fou sécu pendant le dev (auth, input, secrets, API). |
| `security-scan` | Audit de la config Claude via AgentShield (`npx -y ecc-agentshield scan`). |
| `security-bounty-hunter` | Chercher des failles **exploitables** (style bug bounty). |
| `repo-scan` | Classer tous les fichiers d'un repo, détecter libs tierces embarquées. |
| `ffuf-web-fuzzing` | Fuzzing web (énumération de répertoires/paramètres) avec ffuf. |
| `semgrep` / `codeql` | Analyse statique (SAST) du code. |
| `supply-chain-risk-auditor` | Évaluer le risque des dépendances. |
| `*-security` (django, laravel, springboot, quarkus, perl, defi-amm, llm-trading) | Secure coding spécifique à un framework. |

---

## 5. 🎯 LE workflow d'audit type

### Étape 0 — Autorisation (OBLIGATOIRE)
Toujours établir : **périmètre** (domaines/IP autorisés) + **preuve d'autorisation** (contrat, scope, bug bounty). Pas d'autorisation = pas de test. Rester non-destructif (pas de DoS, pas d'exploitation agressive).

### Étape 1 — Reconnaissance externe (boîte noire)
> « J'ai une autorisation sur `cible.com`, périmètre = [...]. Fais une recon complète. »

- DNS (A/AAAA/MX/NS/TXT), détection CDN/WAF (Cloudflare…)
- En-têtes HTTP (HSTS, CSP, X-Frame-Options, X-Content-Type-Options…)
- Config TLS (versions, certificat)
- Fingerprint de la stack (framework, bundle JS, backend)
- Énumération d'endpoints / fichiers sensibles (`.git`, `.env`, `/api`…)
- Analyse du bundle JS (endpoints API, secrets, stockage de token)

### Étape 2 — Audit du code source (si accès)
> « Charge la checklist sécu [langage] puis lance security-reviewer sur le repo. »

- `code-explorer` pour cartographier
- `security-audit-reference` → checklist du langage
- `security-reviewer` + reviewer de la techno
- `semgrep` / `codeql` pour le SAST

### Étape 3 — Tests ciblés
- Auth : énumération d'utilisateurs, **rate-limiting / brute-force**, gestion de session, JWT
- Autorisation : IDOR, élévation de privilèges, mass assignment
- Injections : SQLi, XSS, SSRF, command injection
- Exposition de données (PII/RGPD), upload de fichiers

### Étape 4 — Rapport
> « Génère le rapport en `.docx` pour le client et en `.md` pour les devs. »

- `.docx` formel (jury/client) : page de garde, synthèse par sévérité, preuves, remédiation
- `.md` technique (devs / autre Claude Code) : actionnable, avec code de correction
- Classer par sévérité (Critique → Faible), mapper sur OWASP, donner des PoC + correctifs

---

## 6. Exemples de prompts prêts à l'emploi

```
« Fais une recon non-destructive sur https://cible-autorisée.com et liste les failles. »

« Charge la checklist sécu Python puis review ce dossier avec security-reviewer. »

« Teste s'il y a un rate-limiting sur le login de cette API (j'ai l'autorisation). »

« /security-scan » (audite ma propre config Claude)

« Lance repo-scan sur ce projet pour classer les fichiers et repérer les libs tierces. »

« Génère un rapport .docx + .md de cet audit, classé par sévérité OWASP. »
```

---

## 7. Outils externes requis (binaires)

Les skills se chargent seuls, mais certains ont besoin de binaires installés :
```bash
brew install semgrep ffuf nmap        # SAST, fuzzing, scan réseau
npx -y ecc-agentshield scan --path ~/.claude   # AgentShield (pas d'install globale nécessaire)
# codeql : voir la doc du skill codeql
```

---

## 8. Installation / synchro sur une autre machine

```bash
curl -fsSL https://raw.githubusercontent.com/romaintoso78/claude-skills/main/remote-install.sh | bash
```
Ça déploie **skills + agents + commands** dans `~/.claude/`. **Redémarre Claude Code** ensuite (pour charger agents & commands). Relance la commande pour mettre à jour.

---

## 9. Bonnes pratiques de permissions (pour un poste de pentest)

- Garder `Bash(ssh *)` (déplacement vers cibles clientes) = risque accepté assumé.
- Garder une **deny-list** de garde-fous **locaux** (`rm -rf /`, `~`, `$HOME`, `mkfs`, `dd of=/dev/*`, `curl|bash`…) — ça ne gêne **jamais** les tests sur cibles distantes.
- Éviter les wildcards d'exécution arbitraire dans l'allowlist (`python3 -c ' *`, `/bin/bash *`).
- Auditer régulièrement sa propre config : `/security-scan`.

---

## 10. Règle d'or ⚖️

**Légal = autorisation écrite + périmètre défini + non-destructif.**
Reconnaissance et tests uniquement sur des cibles que tu es explicitement autorisé à tester (ton infra, engagement de pentest, programme de bug bounty, CTF, lab). Dans le doute : on s'arrête et on demande.
