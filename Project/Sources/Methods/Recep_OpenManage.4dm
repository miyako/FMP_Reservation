// 受付管理ウインドウを開く（シングルトン。開かれていれば前面に出す）
#DECLARE($recepWin : Integer)

ARRAY LONGINT($wins; 0)
var $win : Integer
var $data : Object
var $title : Text
var $i : Integer

WINDOW LIST($wins)
For ($i; 1; Size of array($wins))
	$title:=Get window title($wins{$i})
	If ($title="受付管理")
		BRING TO FRONT($wins{$i})
		return 
	End if
End for

$data:=New object
$data.recepWin:=$recepWin
$win:=Open form window("manage"; Palette form window)
DIALOG("manage"; $data; *)
