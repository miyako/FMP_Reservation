// 受付管理フォームの表示を更新する（受付管理フォームのコンテキストで実行すること）
var $stats : Object

$stats:=Recep_Stats()
Form.rows:=$stats.rows
