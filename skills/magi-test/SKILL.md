---
name: magi-test
description: "三機(Claude/Gemini/Codex)平行審查測試，評估覆蓋率、邊界條件、異常處理後投票共識"
---

# MAGI Test 快捷指令

> `/magi-test [feature]` - 測試覆蓋評估

此指令為 `/magi test [feature]` 的快捷方式。

## 使用方式

```
/magi-test 用戶登入功能
/magi-test src/services/payment.ts
```

## 執行內容

自動啟動 MAGI 三機平行分析：

| 機體 | 引擎 | 分析重點 |
|------|------|----------|
| MELCHIOR-1 | Claude | 測試策略、覆蓋完整性 |
| BALTHASAR-2 | Gemini | 測試品質、Mock 使用合理性、測試隔離性 |
| CASPER-3 | Codex | 安全測試覆蓋、負面測試、邊界條件 |

---

## 執行方式

此指令只決定任務類型為 `test`，執行規則不在此重述，以主 skill `magi` 為準：

1. 呼叫 `magi` skill（plugin 安裝時名稱可能帶 `magi-system:` 前綴），任務類型 `test`，參數為使用者輸入。
2. 依主 skill 的「強制執行規則」平行啟動三機；模型與 `reasoningEffort` 取其「模型設定」表中 `test` 那一列。
3. 尚未載入主 skill 前，不要自行啟動任何分析。

---

完整的投票機制與共識報告格式，見主 skill `magi`（`skills/SKILL.md`）。
