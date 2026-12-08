//%attributes = {"invisible":true}
// /PACKAGE とパス解決の診断
var $t : Text
$t:="pkg="+Folder("/PACKAGE").platformPath
LOG EVENT(Into system standard outputs; $t+Char(Line feed))
$t:="pkgExists="+Choose(Folder("/PACKAGE").exists; "1"; "0")
$t+=", dataExists="+Choose(Folder("/PACKAGE/Data").exists; "1"; "0")
LOG EVENT(Into system standard outputs; $t+Char(Line feed))
Folder("/PACKAGE/Data/Tickets").create()
$t:="created="+Choose(Folder("/PACKAGE/Data/Tickets").exists; "1"; "0")
LOG EVENT(Into system standard outputs; $t+Char(Line feed))
QUIT 4D
