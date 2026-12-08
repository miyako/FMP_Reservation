// 新規受付：受付番号を発行して保存する
#DECLARE() -> $number : Text

var $e : 4D.Entity

$e:=ds.Receptions.new()
$e.number:=Recep_NextNumber()
$e.active:=True
$e.createdAt:=Recep_Timestamp()
$e.createdBy:=Current user
$e.modifiedAt:=Recep_Timestamp()
$e.modifiedBy:=Current user
$e.save()

$number:=$e.number
