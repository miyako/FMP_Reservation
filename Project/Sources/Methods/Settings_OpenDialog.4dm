// 受付設定フォームをモーダル表示する
#DECLARE() -> $saved : Boolean

var $win : Integer
var $data : Object
var $entity : 4D.Entity

App_EnsureSeed
$entity:=App_SettingsEntity()

$data:=New object
$data.s:=Settings_Mirror($entity)

$win:=Open form window("settings")
DIALOG("settings"; $data)
CLOSE WINDOW($win)

$saved:=False
If (OK=1)
	$saved:=Settings_Save($data.s; $entity)
End if
