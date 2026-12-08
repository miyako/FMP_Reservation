// 受付画面の表示を更新する（受付画面のフォームコンテキストで実行すること）
var $stats : Object

$stats:=Recep_Stats()
Form.currentNumber:=$stats.currentNumber
Form.waitingCount:=$stats.waitingCount
Form.waitTime:=$stats.waitTime
Form.rows:=$stats.rows
