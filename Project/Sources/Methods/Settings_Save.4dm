// 設定フォームの値を保存する
#DECLARE($mirror : Object; $entity : 4D.Entity) -> $saved : Boolean

If ($mirror=Null) | ($entity=Null)
	$saved:=False
	return 
End if

$entity.systemTitle:=$mirror.systemTitle
$entity.companyName:=$mirror.companyName
$entity.companyPostalCode:=$mirror.companyPostalCode
$entity.companyAddress:=$mirror.companyAddress
$entity.companyEmail:=$mirror.companyEmail
$entity.companyTel:=$mirror.companyTel
$entity.waitMinutes:=$mirror.waitMinutes
$entity.comment:=$mirror.comment
$entity.printTicket:=$mirror.printTicket
$entity.modifiedAt:=Recep_Timestamp()
$entity.modifiedBy:=Current user
$saved:=$entity.save().success
