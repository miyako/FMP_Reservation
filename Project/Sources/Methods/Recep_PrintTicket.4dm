// 受付票をPDFで出力する
// FileMaker版は印刷ダイアログを経由していたが、4D移植版はダイアログをブロックしないよう
// 常にPDFファイルへ出力する（印刷はPDFを印刷する運用を想定）
#DECLARE($number : Text)

var vticketNo : Text
var vticketCompany : Text
var vticketDate : Text
var $dir : 4D.Folder
var $file : 4D.File
var $height : Integer
var $settings : 4D.Entity

$settings:=App_SettingsEntity()

$dir:=Folder("/PACKAGE/Data/Tickets")
$dir.create()
$file:=$dir.file("受付票_"+$number+".pdf")

vticketNo:=$number
vticketCompany:=$settings.companyName
vticketDate:=String(Current date)+" "+String(Current time)

SET PRINT OPTION(Destination option; 3; $file.platformPath)
FORM LOAD("ticket")
$height:=Print form("ticket"; Form detail)
FORM UNLOAD

LOG EVENT(Into system standard outputs; "ticket PDF: "+$file.platformPath+Char(Line feed))
