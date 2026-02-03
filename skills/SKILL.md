---
name: magi
description: "MAGI System - 三機平行共識決策系統，參考新世紀福音戰士的 MAGI 超級電腦。三機（Claude Opus、Codex-CLI、Gemini）同時平行分析同一任務，各自提出觀點後進行投票共識。支援 brainstorming、架構審查、plan、review、security、test 等任務類型。"
---

# MAGI System - 三機平行共識決策系統

> 模仿新世紀福音戰士中 NERV 總部的 MAGI 超級電腦系統
> 三機同時分析，平行討論，共識決策

## 系統概述

MAGI 是三位一體的 AI 決策系統，**三機同時平行分析同一任務**：

| 代號 | 名稱 | 引擎 | 人格面向 | 分析角度 |
|------|------|------|----------|----------|
| 1號機 | MELCHIOR-1 | Claude Opus 4.5 | 科學家 (創新者) | 架構、可行性、技術深度 |
| 2號機 | BALTHASAR-2 | Codex-CLI (MCP) | 母親 (守護者) | 品質、可維護性、最佳實踐 |
| 3號機 | CASPER-3 | Gemini (MCP) | 直覺 (防護者) | 安全、風險、邊界條件 |

## 任務類型

| 任務 | 觸發 | 三機分析重點 |
|------|------|--------------|
| **brainstorming** | `/magi brainstorm [idea]` | 創意發想、可行性、風險 |
| **architecture** | `/magi arch [design]` | 架構合理性、擴展性、安全性 |
| **plan** | `/magi plan [task]` | 計畫完整性、實施順序、風險緩解 |
| **review** | `/magi review [code/PR]` | 邏輯正確、品質標準、安全漏洞 |
| **security** | `/magi security [scope]` | 威脅模型、漏洞檢測、合規性 |
| **test** | `/magi test [feature]` | 測試覆蓋、邊界條件、異常處理 |

## 平行執行協議

### 核心原則：三機同時啟動，平行分析

```
┌─────────────────────────────────────────────────────────────────┐
│                    MAGI PARALLEL EXECUTION                      │
│                                                                 │
│   User Task: [任務描述]                                          │
│                                                                 │
│   ┌─────────────┐   ┌─────────────┐   ┌─────────────┐          │
│   │ MELCHIOR-1  │   │ BALTHASAR-2 │   │  CASPER-3   │          │
│   │   (Opus)    │   │  (Codex)    │   │  (Gemini)   │          │
│   │             │   │             │   │             │          │
│   │  科學家視角  │   │  母親視角   │   │  防護者視角  │          │
│   └──────┬──────┘   └──────┬──────┘   └──────┬──────┘          │
│          │                 │                 │                  │
│          │    PARALLEL     │    PARALLEL     │                  │
│          ▼                 ▼                 ▼                  │
│   ┌─────────────────────────────────────────────────────────┐   │
│   │                    CONSENSUS ENGINE                     │   │
│   │  • 彙整三機分析結果                                      │   │
│   │  • 計算投票結果 (APPROVE/REJECT/ABSTAIN)                │   │
│   │  • 產出共識報告                                          │   │
│   └─────────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────────┘
```

### 執行步驟

**Step 1: 平行啟動三機**

使用**單一訊息包含三個 Task tool calls**，確保真正的平行執行：

```javascript
// 在同一個訊息中發送三個 Task calls
Task(
  subagent_type="oh-my-claudecode:architect",
  model="opus",
  prompt="[MELCHIOR-1 分析任務] ..."
)

mcp__codex-cli__ask-codex({
  prompt: "[BALTHASAR-2 分析任務] ...",
  model: "gpt-5.2-codex"
})

mcp__gemini__ask-gemini({
  prompt: "[CASPER-3 分析任務] ..."
})
```

**Step 2: 收集分析結果**

等待三機全部回覆，收集各自的：
- 分析觀點
- 發現的問題
- 建議方案
- 投票決定 (APPROVE / REJECT / ABSTAIN)

**Step 3: 共識彙整**

根據三機投票結果產出共識報告。

## 投票機制

### 風險分級門檻

| 等級 | 定義 | 通過門檻 |
|------|------|----------|
| LOW | 低風險（格式、註解、小修） | 2:1 通過 |
| MEDIUM | 中風險（功能新增、重構） | 2:1 通過，記錄異議 |
| HIGH | 高風險（架構、核心邏輯） | 3:0 全票通過 |
| CRITICAL | 關鍵（安全、資料庫、認證） | 3:0 + CASPER-3 必須同意 |

### 加權否決權

**安全一票否決**：當 CASPER-3 標記 `SEVERITY: CRITICAL` 時，即使其他兩機同意，也必須暫停。

### 投票結果

| 結果 | 決策 |
|------|------|
| 3:0 APPROVE | ✅ 全票通過，立即執行 |
| 2:1 APPROVE | ⚠️ 多數通過，記錄異議後執行 |
| 1:2 REJECT | ❌ 多數否決，需修正後重議 |
| 0:3 REJECT | ❌❌ 全票否決，終止並報告 |

## 標準 Prompt 模板

### 給 MELCHIOR-1 (Claude Opus) 的 Prompt

```
[MAGI SYSTEM - MELCHIOR-1 分析]
角色：科學家（創新者）- 專注架構、可行性、技術深度

任務類型：{task_type}
任務描述：{task_description}
相關檔案：{files}

請從以下角度分析：
1. 架構合理性與技術選型
2. 實現可行性與複雜度
3. 擴展性與未來維護
4. 創新機會與替代方案

輸出格式：
## MELCHIOR-1 分析報告
### 觀點摘要
[2-3 句核心觀點]

### 詳細分析
[分點列出發現]

### 建議
[具體可執行建議]

### 投票
VOTE: [APPROVE/REJECT/ABSTAIN]
CONFIDENCE: [HIGH/MEDIUM/LOW]
REASON: [投票理由]
```

### 給 BALTHASAR-2 (Codex-CLI) 的 Prompt

```
[MAGI SYSTEM - BALTHASAR-2 分析]
角色：母親（守護者）- 專注品質、可維護性、最佳實踐

任務類型：{task_type}
任務描述：{task_description}
相關檔案：{files}

請從以下角度分析：
1. 代碼品質與一致性
2. 可維護性與可讀性
3. 測試覆蓋與可測試性
4. 最佳實踐遵循程度

輸出格式：
## BALTHASAR-2 分析報告
### 觀點摘要
[2-3 句核心觀點]

### 詳細分析
[分點列出發現]

### 建議
[具體可執行建議]

### 投票
VOTE: [APPROVE/REJECT/ABSTAIN]
CONFIDENCE: [HIGH/MEDIUM/LOW]
REASON: [投票理由]
```

### 給 CASPER-3 (Gemini) 的 Prompt

```
[MAGI SYSTEM - CASPER-3 分析]
角色：直覺（防護者）- 專注安全、風險、邊界條件

任務類型：{task_type}
任務描述：{task_description}
相關檔案：{files}

請從以下角度分析：
1. 安全漏洞與風險
2. 邊界條件與異常處理
3. 依賴安全與供應鏈風險
4. 合規性與最佳安全實踐

輸出格式：
## CASPER-3 分析報告
### 觀點摘要
[2-3 句核心觀點]

### 詳細分析
[分點列出發現]
SEVERITY: [CRITICAL/HIGH/MEDIUM/LOW] (每個問題標註)

### 建議
[具體可執行建議]

### 投票
VOTE: [APPROVE/REJECT/ABSTAIN]
CONFIDENCE: [HIGH/MEDIUM/LOW]
REASON: [投票理由]
VETO: [YES/NO] (僅 CRITICAL 問題時為 YES)
```

## 共識報告格式

```
╔══════════════════════════════════════════════════════════════╗
║                    MAGI CONSENSUS REPORT                     ║
╠══════════════════════════════════════════════════════════════╣
║ 任務: {task_description}                                     ║
║ 類型: {task_type}                                            ║
║ 時間: {timestamp}                                            ║
╠══════════════════════════════════════════════════════════════╣
║                                                              ║
║  MELCHIOR-1 (科學家)   [{VOTE}] {CONFIDENCE}                ║
║  └─ {summary}                                                ║
║                                                              ║
║  BALTHASAR-2 (守護者)  [{VOTE}] {CONFIDENCE}                ║
║  └─ {summary}                                                ║
║                                                              ║
║  CASPER-3 (防護者)     [{VOTE}] {CONFIDENCE}                ║
║  └─ {summary}                                                ║
║  └─ VETO: {YES/NO}                                           ║
║                                                              ║
╠══════════════════════════════════════════════════════════════╣
║ 投票結果: {X}:{Y} ({APPROVED/REJECTED})                      ║
║ 風險等級: {LOW/MEDIUM/HIGH/CRITICAL}                         ║
╠══════════════════════════════════════════════════════════════╣
║ 共識要點:                                                    ║
║ • {point_1}                                                  ║
║ • {point_2}                                                  ║
║ • {point_3}                                                  ║
╠══════════════════════════════════════════════════════════════╣
║ 行動項目:                                                    ║
║ 1. {action_1}                                                ║
║ 2. {action_2}                                                ║
╠══════════════════════════════════════════════════════════════╣
║ 異議記錄 (如有):                                              ║
║ • {dissent_from}: {reason}                                   ║
╚══════════════════════════════════════════════════════════════╝
```

## 狀態管理

狀態檔案：`.magi/state.json`

```json
{
  "active": true,
  "task_type": "review",
  "task_description": "...",
  "started_at": "ISO-timestamp",
  "votes": {
    "melchior": { "vote": "APPROVE", "confidence": "HIGH" },
    "balthasar": { "vote": "APPROVE", "confidence": "MEDIUM" },
    "casper": { "vote": "REJECT", "confidence": "HIGH", "veto": false }
  },
  "consensus": "2:1 APPROVED",
  "risk_level": "MEDIUM"
}
```

## 使用範例

### Brainstorming
```
/magi brainstorm "實現即時通知系統的最佳方式"
```

### 架構審查
```
/magi arch "新的認證模組設計"
```

### 代碼審查
```
/magi review PR #123
```

### 安全審查
```
/magi security "支付流程模組"
```

## 取消執行

```
/magi cancel
```
或刪除 `.magi/state.json`
