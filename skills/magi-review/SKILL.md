---
name: magi-review
description: "三機(Claude/Gemini/Codex)平行審查代碼，評估邏輯、品質、安全漏洞後投票共識"
---

# MAGI Review 快捷指令

> `/magi-review [code/PR]` - 代碼品質審查

此指令為 `/magi review [code/PR]` 的快捷方式。

## 使用方式

```
/magi-review PR #123
/magi-review src/auth/login.ts
```

## 執行內容

自動啟動 MAGI 三機平行分析：

| 機體 | 引擎 | 分析重點 |
|------|------|----------|
| MELCHIOR-1 | Claude | 邏輯正確性、架構一致性 |
| BALTHASAR-2 | Gemini | 代碼品質、命名一致性、錯誤處理 |
| CASPER-3 | Codex | OWASP Top 10、注入漏洞、機密洩漏 |

---

## 執行方式

此指令只決定任務類型為 `review`，執行規則不在此重述，以主 skill `magi` 為準：

1. 呼叫 `magi` skill（plugin 安裝時名稱可能帶 `magi-system:` 前綴），任務類型 `review`，參數為使用者輸入。
2. 依主 skill 的「強制執行規則」平行啟動三機；模型與 `reasoningEffort` 取其「模型設定」表中 `review` 那一列。
3. 尚未載入主 skill 前，不要自行啟動任何分析。

---

完整的投票機制與共識報告格式，見主 skill `magi`（`skills/SKILL.md`）。
