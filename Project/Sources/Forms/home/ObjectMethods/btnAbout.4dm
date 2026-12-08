// 「About」「Info」ボタン：アプリ情報を表示する
If (FORM Event.objectName="btnAbout")
	ALERT("予約受付システム（4D移植版）\n原作: Claris FileMaker サンプル App 0097\n提供: 株式会社スプラッシュ / Claris International Inc.")
Else 
	ALERT("受付設定で会社情報・お待ち時間・コメントを設定できます。\n受付開始でその日の受付を開始します。")
End if
