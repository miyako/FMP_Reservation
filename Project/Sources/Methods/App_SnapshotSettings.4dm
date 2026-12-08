// 設定フォームへ渡すスナップショット（受付画面の表示用）
#DECLARE() -> $snapshot : Object

var $e : 4D.Entity

App_EnsureSeed
$e:=App_SettingsEntity()

$snapshot:=New object
$snapshot.companyName:=$e.companyName
$snapshot.companyInfo:=$e.companyName+"\n"+$e.companyPostalCode+"\n"+$e.companyAddress+"\nTel: "+$e.companyTel+"\nEmail: "+$e.companyEmail
$snapshot.waitMinutes:=$e.waitMinutes
$snapshot.printTicket:=$e.printTicket
