// 確認ダイアログ。ヘッドレス実行では停止しないよう自動的に「はい」を返す
#DECLARE($message : Text) -> $confirmed : Boolean

If (Application info.headless)
	$confirmed:=True
Else 
	CONFIRM($message)
	$confirmed:=(OK=1)
End if
