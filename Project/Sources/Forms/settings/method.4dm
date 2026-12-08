// 受付設定フォーム：編集開始時にエンティティの値をミラーする
Case of 
	: (FORM Event.code=On Load)
		If (Value type(Form.s)#Is object)
			Form.s:=New object
		End if
End case
