# MAGI System

> 參考新世紀福音戰士的 MAGI 超級電腦 - 三機平行共識決策系統

## 概述

MAGI 是一個 AI 多模型協作系統，讓三個不同的 AI 模型同時平行分析同一任務，各自從不同視角提出觀點，最終透過投票機制達成共識。

## 三大母體

| 代號 | 名稱 | 引擎 | 人格面向 | 分析角度 |
|------|------|------|----------|----------|
| 1號機 | MELCHIOR-1 | Claude Opus 4.5 | 科學家 (創新者) | 架構、可行性、技術深度 |
| 2號機 | BALTHASAR-2 | Codex-CLI (MCP) | 母親 (守護者) | 品質、可維護性、最佳實踐 |
| 3號機 | CASPER-3 | Gemini (MCP) | 直覺 (防護者) | 安全、風險、邊界條件 |

## 支援任務類型

| 任務 | 指令 | 說明 |
|------|------|------|
| Brainstorming | `/magi brainstorm [idea]` | 創意發想與可行性分析 |
| 架構審查 | `/magi arch [design]` | 架構設計評估 |
| 計畫制定 | `/magi plan [task]` | 工作計畫制定 |
| 代碼審查 | `/magi review [code/PR]` | 代碼品質審查 |
| 安全審查 | `/magi security [scope]` | 安全漏洞掃描 |
| 測試審查 | `/magi test [feature]` | 測試覆蓋評估 |

## 共識機制

### 風險分級門檻

| 等級 | 定義 | 通過門檻 |
|------|------|----------|
| LOW | 低風險 | 2:1 通過 |
| MEDIUM | 中風險 | 2:1 通過，記錄異議 |
| HIGH | 高風險 | 3:0 全票通過 |
| CRITICAL | 關鍵 | 3:0 + CASPER-3 必須同意 |

### 安全一票否決權

當 CASPER-3 標記 `SEVERITY: CRITICAL` 並投下 `VETO: YES` 時，即使其他兩機同意，系統仍判定為 **REJECTED**。

## 架構

```
User Task → 平行啟動三機 → 收集分析 → 共識彙整 → 報告
              ↓
    ┌────────┼────────┐
    ↓        ↓        ↓
MELCHIOR  BALTHASAR  CASPER
 (Opus)   (Codex)   (Gemini)
    ↓        ↓        ↓
    └────────┼────────┘
              ↓
         投票共識
```

## 安裝

### 方式一：透過 Claude Code Plugin 安裝（推薦）

1. 在 Claude Code 中執行 `/plugin`
2. 選擇 **Marketplaces** 分頁
3. 選擇 **Add Marketplace**
4. 輸入：`wilber-chen/MAGI`（或本 repo 的 GitHub 路徑）
5. 返回 **Discover** 分頁，安裝 `magi-system`
6. 重啟 Claude Code 即可使用

### 方式二：手動安裝

將 `skills/` 目錄複製到 `~/.claude/skills/magi-system/`：

```bash
git clone https://github.com/wilber-chen/MAGI.git
cp -r MAGI/skills/* ~/.claude/skills/magi-system/
```

## 前置需求

- [Claude Code CLI](https://docs.anthropic.com/en/docs/claude-code)
- MCP 設定（用於 BALTHASAR-2 和 CASPER-3）：
  - `codex-cli` MCP server - [安裝指南](https://github.com/openai/codex)
  - `gemini` MCP server - [安裝指南](https://github.com/anthropics/anthropic-cookbook)

## 授權

MIT License

## 致謝

靈感來自《新世紀福音戰士》中的 MAGI 超級電腦系統。
