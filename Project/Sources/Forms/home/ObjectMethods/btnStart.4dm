// 「受付開始」ボタン：受付番号を初期化し、受付画面を開くよう親に伝える
If (App_Confirm("受付番号を初期化して受付を開始します。よろしいですか？"))
	Recep_Reset
	Form.action:="start"
	ACCEPT
End if
