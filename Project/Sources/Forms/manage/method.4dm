// 受付管理フォーム：表示時に待ち行列を更新する
Case of 
	: (FORM Event.code=On Load)
		Recep_RefreshQueue
End case
