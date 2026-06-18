# product0617

## Git 自動同步建議

為了讓每次檔案變更都能自動提交與推送，專案已加入監看腳本：

- 執行方式：
  ```bash
  chmod +x scripts/auto_commit_push.sh
  ./scripts/auto_commit_push.sh
  ```
- 腳本功能：
  - 持續監看 Git 狀態
  - 當有變更時自動 `git add -A`
  - 自動建立 commit，訊息格式為 `auto-update YYYY-MM-DD HH:MM:SS`
  - 自動執行 `git push origin HEAD`
- 建議搭配：
  - 先確認遠端分支已正確設定
  - 避免把機密資訊一起提交
  - 若要停止，直接在終端機中按 `Ctrl + C`

## 專案規則

- 修改前先說明計畫
- 遵守目前資料夾與檔名規則
- 新增功能時補上必要註解或 README 說明
- 完成後檢查 lint、型別與測試結果
