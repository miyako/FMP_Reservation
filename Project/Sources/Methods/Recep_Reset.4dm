// 受付番号を初期化する（全受付レコードを削除）
var $sel : 4D.EntitySelection

$sel:=ds.Receptions.all()
If ($sel#Null)
	$sel.drop()
End if
