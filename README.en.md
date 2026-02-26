**English** | [繁體中文](./README.md)

# MAGI System

> Inspired by the MAGI supercomputer from Neon Genesis Evangelion — A tri-engine parallel consensus decision system

## Overview

MAGI is a multi-AI-model collaboration system that runs three different AI models in parallel to analyze the same task. Each model provides its perspective from a unique angle, and a final decision is reached through a voting mechanism.

## The Three Magi

| Unit | Name | Engine | Persona | Analysis Focus |
|------|------|--------|---------|----------------|
| Unit-1 | MELCHIOR-1 | Claude (opus/sonnet) | Scientist (Innovator) | Architecture, feasibility, technical depth |
| Unit-2 | BALTHASAR-2 | Gemini 3 (MCP) | Mother (Guardian) | Quality, maintainability, best practices |
| Unit-3 | CASPER-3 | Codex-CLI (MCP) | Instinct (Protector) | Security, risk, edge cases |

## Commands

### Main Command
```
/magi [subcommand] [arguments]
```

### Shortcut Commands
```
/magi-brainstorm [idea]     # Brainstorming
/magi-arch [design]         # Architecture review
/magi-plan [task]           # Plan formulation
/magi-review [code/PR]      # Code review
/magi-security [scope]      # Security audit
/magi-test [feature]        # Test review
```

### Utility Commands
```
/magi help                  # Show usage guide
/magi cancel                # Cancel ongoing analysis
```

## Supported Task Types

| Task | Main Command | Shortcut | Tri-Engine Focus |
|------|-------------|----------|------------------|
| **Brainstorming** | `/magi brainstorm [idea]` | `/magi-brainstorm` | Creativity, feasibility, risk |
| **Architecture Review** | `/magi arch [design]` | `/magi-arch` | Soundness, scalability, security |
| **Plan Formulation** | `/magi plan [task]` | `/magi-plan` | Completeness, sequencing, risk mitigation |
| **Code Review** | `/magi review [code/PR]` | `/magi-review` | Correctness, quality standards, vulnerabilities |
| **Security Audit** | `/magi security [scope]` | `/magi-security` | Threat modeling, vulnerability detection, compliance |
| **Test Review** | `/magi test [feature]` | `/magi-test` | Coverage, edge cases, exception handling |

## Model Configuration

### Model Selection by Task Type

| Task Type | MELCHIOR-1 (Claude) | BALTHASAR-2 (Gemini) | CASPER-3 (Codex) |
|-----------|---------------------|---------------------|------------------|
| **brainstorm** | `opus` | `gemini-3-pro-preview` | `gpt-5.2` + high |
| **architecture** | `opus` | `gemini-3-pro-preview` | `gpt-5.1-codex-max` + xhigh |
| **plan** | `opus` | `gemini-3-pro-preview` | `gpt-5.2-codex` + high |
| **review** | `sonnet` | `gemini-3-flash-preview` | `gpt-5.2-codex` + medium |
| **security** | `opus` | `gemini-3-pro-preview` | `gpt-5.1-codex-max` + xhigh |
| **test** | `sonnet` | `gemini-3-flash-preview` | `gpt-5.2-codex` + medium |

### Available Models

**Claude (MELCHIOR-1)**
| Model | Characteristics |
|-------|----------------|
| `opus` | Strongest reasoning, deep analysis |
| `sonnet` | Balanced performance and speed |
| `haiku` | Fast and lightweight |

**Gemini (BALTHASAR-2)**
| Model | Characteristics | Status |
|-------|----------------|--------|
| `gemini-3-pro-preview` | Latest flagship, strong reasoning | ⭐ Recommended |
| `gemini-3-flash-preview` | Gemini 3 fast edition | ⭐ Recommended |
| `gemini-2.5-pro` | Stable release | ⚠️ Sunset 2026-06 |
| `gemini-2.5-flash` | Fast, low latency | ⚠️ Sunset 2026-06 |

**Codex-CLI (CASPER-3)**
| Model | Characteristics |
|-------|----------------|
| `gpt-5.1-codex-max` | Strongest reasoning |
| `gpt-5.2-codex` | Balanced performance (default) |
| `gpt-5.2` | General purpose |

**reasoningEffort Parameter** (Codex)
| Level | Use Case |
|-------|----------|
| `low` | Quick, simple tasks |
| `medium` | Standard review tasks |
| `high` | Deep thinking required |
| `xhigh` | Complex security/architecture analysis |

## Data Governance

> ⚠️ **Important**: MAGI sends task content to three AI providers simultaneously (Claude/Gemini/Codex)

### Data Classification

| Level | Definition | MAGI Eligibility |
|-------|-----------|-----------------|
| **PUBLIC** | Public information, open-source code | ✅ Safe to use |
| **INTERNAL** | Internal docs, non-sensitive code | ⚠️ Remove identifiers first |
| **CONFIDENTIAL** | Sensitive data, customer information | ❌ Do not use |
| **RESTRICTED** | PII, financial, medical data | ❌ Do not use |

### Pre-Use Checklist

- [ ] Task content contains no sensitive/personal data
- [ ] API keys and secrets have been removed
- [ ] Complies with your organization's data transmission policy

## Consensus Mechanism

### Risk-Level Thresholds

| Level | Definition | Passing Threshold |
|-------|-----------|-------------------|
| LOW | Low risk | 2:1 majority |
| MEDIUM | Medium risk | 2:1 majority, dissent recorded |
| HIGH | High risk | 3:0 unanimous |
| CRITICAL | Critical | 3:0 unanimous + CASPER-3 must agree |

### Security Veto Power

When CASPER-3 flags `SEVERITY: CRITICAL` and casts `VETO: YES`, the system verdict is **REJECTED** even if the other two units approve.

### ABSTAIN Voting Rules

| Scenario | Tally | Result |
|----------|-------|--------|
| 2A + 0R + 1AB | 2:0 | APPROVE ✅ |
| 1A + 1R + 1AB | 1:1 | REJECT ❌ |
| 1A + 0R + 2AB | Insufficient votes | INCONCLUSIVE ⚠️ |

**Quorum**: A minimum of 2 valid votes is required to reach a decision.

### Timeout & Degradation

| Unit | Default Timeout | xhigh Mode |
|------|----------------|------------|
| MELCHIOR-1 | 180s | 300s |
| BALTHASAR-2 | 180s | 300s |
| CASPER-3 | 300s | 480s |

| Scenario | Handling |
|----------|----------|
| 1 unit timeout | Proceed with 2 units |
| 2 units timeout | Abort analysis |
| MCP connection failure | Retry once, then degrade |

## Execution Flow

```
┌─────────────────────────────────────────────────────────────┐
│  Phase 1: MAGI Decision (Tri-Engine Parallel)               │
│  ┌───────────┐  ┌───────────┐  ┌───────────┐               │
│  │ MELCHIOR  │  │ BALTHASAR │  │  CASPER   │               │
│  │  (Claude) │  │  (Gemini) │  │  (Codex)  │               │
│  └─────┬─────┘  └─────┬─────┘  └─────┬─────┘               │
│        └──────────────┼──────────────┘                      │
│                       ▼                                     │
│            Consensus Report + Action Items                  │
├─────────────────────────────────────────────────────────────┤
│  Phase 2: User Confirmation                                 │
│        "Execute all" or "Execute 1, 3"                      │
├─────────────────────────────────────────────────────────────┤
│  Phase 3: Single-Engine Execution                           │
│        Claude executes action items locally, one by one     │
├─────────────────────────────────────────────────────────────┤
│  (Optional) Re-run MAGI review on implementation            │
└─────────────────────────────────────────────────────────────┘
```

> 💡 **Design Principle**: MAGI handles "decisions" (diverse perspectives reduce risk), a single engine handles "execution" (avoids conflicts)

## Installation

### Option 1: Via Claude Code Plugin (Recommended)

1. Run `/plugin` in Claude Code
2. Go to the **Marketplaces** tab
3. Select **Add Marketplace**
4. Enter: `weiting-tw/MAGI-System` (or this repo's GitHub path)
5. Go back to the **Discover** tab and install `magi-system`
6. Restart Claude Code to start using it

### Option 2: Manual Installation

Copy the `skills/` directory to `~/.claude/skills/magi-system/`:

```bash
git clone https://github.com/weiting-tw/MAGI-System.git
cp -r MAGI-System/skills/* ~/.claude/skills/magi-system/
```

## Prerequisites

- [Claude Code CLI](https://docs.anthropic.com/en/docs/claude-code)
- MCP configuration (for BALTHASAR-2 and CASPER-3):
  - `gemini` MCP server - [Gemini CLI](https://github.com/google-gemini/gemini-cli)
  - `codex-cli` MCP server - [Codex CLI](https://github.com/openai/codex)

## License

MIT License

## Acknowledgments

Inspired by the MAGI supercomputer system from *Neon Genesis Evangelion*.
