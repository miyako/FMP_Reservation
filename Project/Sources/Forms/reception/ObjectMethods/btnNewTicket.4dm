// 「受付は こちらから」ボタン：受付番号を発行する
var $number : Text
$number:=Recep_Issue
Recep_RefreshBoard
If (Form.printTicket)
	Recep_PrintTicket($number)
End if
