// 受付掲示板の現在状態を返す（ご案内中番号・待ち組数・予想待ち時間・番号一覧）
#DECLARE() -> $stats : Object

var $all : 4D.EntitySelection
var $waiting : 4D.EntitySelection
var $rows : Collection
var $e : 4D.Entity
var $settings : 4D.Entity

App_EnsureSeed
$settings:=App_SettingsEntity()
$all:=ds.Receptions.all().orderBy("number asc")
$waiting:=ds.Receptions.query("active = :1"; True).orderBy("number asc")

$stats:=New object
If ($waiting.length>0)
	$stats.currentNumber:=$waiting.first().number
Else 
	$stats.currentNumber:="--"
End if

$stats.waitingCount:=String($waiting.length)+" 組"
$stats.waitTime:=String($waiting.length*$settings.waitMinutes)+" 分"

$rows:=New collection
For each ($e; $all)
	$rows.push(New object("ID"; $e.ID; "number"; $e.number; "status"; Choose($e.active; "未"; "済")))
End for each
$stats.rows:=$rows
