// 次の受付番号（3桁ゼロ埋め）を返す
#DECLARE() -> $number : Text

var $last : Integer
var $es : 4D.EntitySelection

$es:=ds.Receptions.all()
$last:=0
If ($es.length>0)
	$last:=Num($es.last().number)
End if

$number:=String($last+1; "000")
