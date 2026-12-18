---
name: magi-brainstorm
description: "三機(Claude/Gemini/Codex)平行分析創意，評估可行性、維護性、安全風險後投票共識"
---

# MAGI Brainstorm 快捷指令

> `/magi-brainstorm [idea]` - 創意發想與可行性分析

此指令為 `/magi brainstorm [idea]` 的快捷方式。

## 使用方式

```
/magi-brainstorm 實現即時通知系統的最佳方式
```

## 執行內容

自動啟動 MAGI 三機平行分析：

| 機體 | 引擎 | 分析重點 |
|------|------|----------|
| MELCHIOR-1 | Claude | 創新可行性、技術選型 |
| BALTHASAR-2 | Gemini | 實作可維護性、團隊匹配度 |
| CASPER-3 | Codex | 安全風險、合規性要求 |

---

## 執行方式

此指令只決定任務類型為 `brainstorm`，執行規則不在此重述，以主 skill `magi` 為準：

1. 呼叫 `magi` skill（plugin 安裝時名稱可能帶 `magi-system:` 前綴），任務類型 `brainstorm`，參數為使用者輸入。
2. 依主 skill 的「強制執行規則」平行啟動三機；模型與 `reasoningEffort` 取其「模型設定」表中 `brainstorm` 那一列。
3. 尚未載入主 skill 前，不要自行啟動任何分析。

---

完整的投票機制與共識報告格式，見主 skill `magi`（`skills/SKILL.md`）。
