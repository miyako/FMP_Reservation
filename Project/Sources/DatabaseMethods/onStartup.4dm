// DatabaseMethods/onStartup: はじめにフォームを開き、受付開始なら受付画面へ進む
App_EnsureSeed

If (Application info.headless)
	// ヘッドレス実行ではUIを開かない（自動テストはプロジェクトメソッドを直接呼ぶ）
	LOG EVENT(Into system standard outputs; "FMP_Reservation headless startup: UI skipped"+Char(Line feed))
	return 
End if

var $data : Object
var $win : Integer

$data:=New object
$win:=Open form window("home")
DIALOG("home"; $data; *)

If ($data.action="start")
	Recep_OpenBoard
End if
