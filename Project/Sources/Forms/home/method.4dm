// はじめにフォーム：表示時に設定データを用意する
Case of 
	: (FORM Event.code=On Load)
		App_EnsureSeed
End case
