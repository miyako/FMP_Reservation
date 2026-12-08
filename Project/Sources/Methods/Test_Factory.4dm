// スクリーンショット取得用のフォームデータファクトリ（dialog_screenshot_with_data から呼ばれる）
// #DECLARE($formName : Text) : Object
// 受付画面・受付管理の撮影では、実際の表示に近い待ち行列データを用意する
#DECLARE($formName : Text) -> $data : Object

$data:=New object

Case of 
	: ($formName="reception")
		Recep_Reset
		var $n : Text
		$n:=Recep_Issue
		Recep_Issue
		Recep_MarkDone(ds.Receptions.query("number = :1"; "001").first().ID)
		Recep_Issue
		$data:=App_SnapshotSettings()
	: ($formName="manage")
		Recep_Reset
		Recep_Issue
		Recep_Issue
		Recep_Issue
	: ($formName="settings")
		App_EnsureSeed
		$data.s:=Settings_Mirror(App_SettingsEntity())
End case
