// 設定エンティティをフォーム編集用オブジェクトにミラーする
#DECLARE($entity : 4D.Entity) -> $mirror : Object

$mirror:=New object
$mirror.systemTitle:=$entity.systemTitle
$mirror.companyName:=$entity.companyName
$mirror.companyPostalCode:=$entity.companyPostalCode
$mirror.companyAddress:=$entity.companyAddress
$mirror.companyEmail:=$entity.companyEmail
$mirror.companyTel:=$entity.companyTel
$mirror.waitMinutes:=$entity.waitMinutes
$mirror.comment:=$entity.comment
$mirror.printTicket:=$entity.printTicket
