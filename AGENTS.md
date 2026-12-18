# MAGI System

Claude Code plugin：以 Markdown skill 實作的三機（Claude / Gemini / Codex）平行共識決策系統，沒有應用程式碼、建置或測試套件。

- 三機模型設定與共識規則以 `skills/SKILL.md` 為唯一準則；README 與各快捷 skill 只引用，不重述。
- 新增或改名 skill 時，同步更新 `.claude-plugin/marketplace.json` 的 `skills` 清單。

## Pointers

- When filing or triaging an issue, read `docs/agents/issue-tracker.md`
- When opening a pull request, read `docs/agents/pull-request.md`
- Before running or reporting verification, read `docs/agents/verification.md`

## Prevent Recurrence

解決問題時若發現會再踩到的坑：先說出誰、在哪個檔、做什麼改動會再踩到；說不出來就不提。能用 assert／type／test 強制就提那個；否則在必經的程式碼位置加註解；都不行才寫進 `docs/agents/<topic>.md` 並在上面 Pointers 加一行。每一層都先等使用者確認；寫入文件時順便刪掉過時、重複或已被強制的條目。
