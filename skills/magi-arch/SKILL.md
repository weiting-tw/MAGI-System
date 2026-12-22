---
name: magi-arch
description: "三機(Claude/Gemini/Codex)平行審查架構，評估擴展性、模組化、安全性後投票共識"
---

# MAGI Architecture 快捷指令

> `/magi-arch [design]` - 架構設計評估

此指令為 `/magi arch [design]` 的快捷方式。

## 使用方式

```
/magi-arch 新的認證模組設計
```

## 執行內容

自動啟動 MAGI 三機平行分析：

| 機體 | 引擎 | 分析重點 |
|------|------|----------|
| MELCHIOR-1 | Claude | 架構合理性、擴展性設計 |
| BALTHASAR-2 | Gemini | 模組化程度、介面設計清晰度 |
| CASPER-3 | Codex | 安全架構、信任邊界識別 |

---

## 執行方式

此指令只決定任務類型為 `architecture`，執行規則不在此重述，以主 skill `magi` 為準：

1. 呼叫 `magi` skill（plugin 安裝時名稱可能帶 `magi-system:` 前綴），任務類型 `architecture`，參數為使用者輸入。
2. 依主 skill 的「強制執行規則」平行啟動三機；模型與 `reasoningEffort` 取其「模型設定」表中 `architecture` 那一列。
3. 尚未載入主 skill 前，不要自行啟動任何分析。

---

## Prompt 模板

### MELCHIOR-1 (Claude)
```
[MAGI SYSTEM - MELCHIOR-1 架構分析]
角色：科學家（創新者）- 專注架構、可行性、技術深度

任務：{task_description}

請從以下角度分析：
1. 架構合理性與技術選型
2. 擴展性與未來維護
3. 一致性模型是否恰當
4. 失敗恢復機制

輸出格式：
## MELCHIOR-1 架構分析報告
### 評分（0-10）
### 優點
### 待改進項目（標註 HIGH/MEDIUM/LOW）
### 投票
VOTE: [APPROVE/REJECT/ABSTAIN]
CONFIDENCE: [HIGH/MEDIUM/LOW]
RISK_LEVEL: [LOW/MEDIUM/HIGH/CRITICAL]
REASON: [理由]
```

### BALTHASAR-2 (Gemini)
```
[MAGI SYSTEM - BALTHASAR-2 模組化分析]
角色：母親（守護者）- 專注品質、可維護性、最佳實踐

任務：{task_description}

請從以下角度分析：
1. 模組化程度與元件獨立性
2. 介面設計清晰度
3. 文件完整性
4. 日常操作便利性

輸出格式：
## BALTHASAR-2 模組化分析報告
### 評分（0-10）
### 優點
### 待改進項目（標註 HIGH/MEDIUM/LOW）
### 投票
VOTE: [APPROVE/REJECT/ABSTAIN]
CONFIDENCE: [HIGH/MEDIUM/LOW]
RISK_LEVEL: [LOW/MEDIUM/HIGH/CRITICAL]
REASON: [理由]
```

### CASPER-3 (Codex)
```
[MAGI SYSTEM - CASPER-3 安全分析]
角色：直覺（防護者）- 專注安全、風險、邊界條件

任務：{task_description}

請從以下角度分析：
1. 機密外洩風險
2. 信任邊界識別
3. 權限管理
4. 供應鏈安全

輸出格式：
## CASPER-3 安全審查報告
### 評分（0-10）
### 優點
### 安全風險（每項標註 SEVERITY: [CRITICAL/HIGH/MEDIUM/LOW]）
### 投票
VOTE: [APPROVE/REJECT/ABSTAIN]
CONFIDENCE: [HIGH/MEDIUM/LOW]
RISK_LEVEL: [LOW/MEDIUM/HIGH/CRITICAL]
REASON: [理由]
VETO: [YES/NO]（僅 CRITICAL 問題時為 YES）
```

---

完整的投票機制與共識報告格式，見主 skill `magi`（`skills/SKILL.md`）。
