// 受付画面を同一プロセスで開く（はじめに→受付開始の遷移）
var $data : Object
var $win : Integer

$data:=App_SnapshotSettings()

$win:=Open form window("reception"; Plain form window)
SET WINDOW RECT($win; 160; 80; 160+1280; 80+760)
DIALOG("reception"; $data; *)
