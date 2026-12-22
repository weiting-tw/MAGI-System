---
name: magi-security
description: "三機(Claude/Gemini/Codex)平行安全審查，掃描OWASP漏洞、威脅建模後投票(CASPER有VETO權)"
---

# MAGI Security 快捷指令

> `/magi-security [scope]` - 安全漏洞掃描

此指令為 `/magi security [scope]` 的快捷方式。

## 使用方式

```
/magi-security 支付流程模組
/magi-security src/api/
```

## 執行內容

自動啟動 MAGI 三機平行分析（深度安全模式）：

| 機體 | 引擎 | 分析重點 |
|------|------|----------|
| MELCHIOR-1 | Claude | 安全架構評估、威脅面分析 |
| BALTHASAR-2 | Gemini | 安全編碼實踐、輸入驗證完整性 |
| CASPER-3 | Codex | 完整威脅建模、滲透測試建議、CVE 掃描 |

## ⚠️ 特別注意

此任務類型的 CASPER-3 使用 `security` 列的模型與 `reasoningEffort: xhigh` 做深度分析，回覆可能需要數分鐘。VETO 規則與其他任務類型相同，以主 skill「加權否決權」為準：只有 `SEVERITY: CRITICAL` 會觸發 VETO；HIGH 問題由 CASPER-3 投 REJECT，照一般票數與風險門檻計算。

---

## 執行方式

此指令只決定任務類型為 `security`，執行規則不在此重述，以主 skill `magi` 為準：

1. 呼叫 `magi` skill（plugin 安裝時名稱可能帶 `magi-system:` 前綴），任務類型 `security`，參數為使用者輸入。
2. 依主 skill 的「強制執行規則」平行啟動三機；模型與 `reasoningEffort` 取其「模型設定」表中 `security` 那一列。
3. 尚未載入主 skill 前，不要自行啟動任何分析。

---

完整的投票機制與共識報告格式，見主 skill `magi`（`skills/SKILL.md`）。
