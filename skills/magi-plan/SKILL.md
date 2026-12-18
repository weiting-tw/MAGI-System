---
name: magi-plan
description: "三機(Claude/Gemini/Codex)平行審查計畫，評估完整性、順序、風險後投票共識"
---

# MAGI Plan 快捷指令

> `/magi-plan [task]` - 工作計畫制定

此指令為 `/magi plan [task]` 的快捷方式。

## 使用方式

```
/magi-plan 重構用戶認證流程
```

## 執行內容

自動啟動 MAGI 三機平行分析：

| 機體 | 引擎 | 分析重點 |
|------|------|----------|
| MELCHIOR-1 | Claude | 計畫完整性、技術路線圖 |
| BALTHASAR-2 | Gemini | 步驟細緻度、依賴順序正確性 |
| CASPER-3 | Codex | 安全實施順序、風險緩解措施 |

---

## 執行方式

此指令只決定任務類型為 `plan`，執行規則不在此重述，以主 skill `magi` 為準：

1. 呼叫 `magi` skill（plugin 安裝時名稱可能帶 `magi-system:` 前綴），任務類型 `plan`，參數為使用者輸入。
2. 依主 skill 的「強制執行規則」平行啟動三機；模型與 `reasoningEffort` 取其「模型設定」表中 `plan` 那一列。
3. 尚未載入主 skill 前，不要自行啟動任何分析。

---

完整的投票機制與共識報告格式，見主 skill `magi`（`skills/SKILL.md`）。
