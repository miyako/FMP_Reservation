// 「リセット」ボタン：本日の受付番号を初期化する
If (App_Confirm("本日の受付番号をすべて削除して初期化します。よろしいですか？"))
	Recep_Reset
	Recep_RefreshQueue
	If (Value type(Form.recepWin)=Is real)
		CALL FORM(Form.recepWin; Formula(Recep_RefreshBoard))
	End if
End if
