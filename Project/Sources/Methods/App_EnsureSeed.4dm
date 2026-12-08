// AppSettingsが空なら、FileMakerサンプル（app0097）から抽出した初期値を投入する
// 値の由来: fm/yoyaku_uketsuke.fmp12 の systemDefault テーブル（fmp2jsonでダンプ）
var $settings : 4D.Entity

$settings:=ds.AppSettings.all().first()
If ($settings=Null)
	$settings:=ds.AppSettings.new()
	$settings.systemTitle:="予約受付管理"
	$settings.companyName:="〇〇動物病院"
	$settings.companyPostalCode:="123-4567"
	$settings.companyAddress:="東京都板橋区△△町 1-2-3"
	$settings.companyEmail:="animalInfo@aaaaaaaaaa.aaaaa"
	$settings.companyTel:="03-1234-56789"
	$settings.waitMinutes:=5
	$settings.comment:="当日の順番受付の方は番号順にお呼びいたします。ご自身で順番をご確認の上、時間に余裕を持ってご来院下さい。"
	$settings.printTicket:=True
	// FileMakerではコンテナ画像を参照するトークンだった値。4D版ではResources/Images/のプレースホルダー画像を使用する
	$settings.systemLogoName:="systemLogo.png"
	$settings.companyLogoName:="companyLogo.png"
	$settings.fmKey:="FE933D12-888A-492C-AE0F-A41CDA1C7B44"
	$settings.createdAt:=Recep_Timestamp()
	$settings.createdBy:="Admin"
	$settings.modifiedAt:=Recep_Timestamp()
	$settings.modifiedBy:="Admin"
	$settings.save()
End if
