// AppSettingsの単一行エンティティを返す
#DECLARE() -> $entity : 4D.Entity

$entity:=ds.AppSettings.all().first()
If ($entity=Null)
	$entity:=ds.AppSettings.new()
End if
