// 「受付済み」ボタン：選択された受付番号を処理済みにする
If (Value type(Form.selected)=Is object)
	Recep_MarkDone(Form.selected.ID)
	Recep_RefreshQueue
	If (Value type(Form.recepWin)=Is real)
		CALL FORM(Form.recepWin; Formula(Recep_RefreshBoard))
	End if
Else 
	ALERT("受付番号を選択してください。")
End if
