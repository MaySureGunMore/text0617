1.回覆修改註解請使用繁體中文
2.修改程式前請先說明計畫
3.優先遵守目前專案的資料夾結構與命名方式
4.新增功能時要一併補上README或必要註解
5.修改完成後要檢查lint、型別或測試結果
6.所有檔案變更都應透過 Git 自動同步；若有變更，請使用 `scripts/auto_commit_push.sh` 監看並自動 commit / push
7.每次 commit 訊息請使用時間戳記格式，例如 `auto-update YYYY-MM-DD HH:MM:SS`
8.提交前請確認不會把敏感資料（API key、密碼、token）一起送出
9.若需要手動處理，請先執行 `git status` 確認變更範圍，再決定是否要暫存與提交