// 指定された受付番号を受付済みにする
#DECLARE($id : Integer)

var $e : 4D.Entity

$e:=ds.Receptions.get($id)
If ($e#Null)
	$e.active:=False
	$e.modifiedAt:=Recep_Timestamp()
	$e.modifiedBy:=Current user
	$e.save()
End if
