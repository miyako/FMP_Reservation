//%attributes = {"invisible":true}
// ヘッドレス自動テスト: ロジック層を実行し、/PACKAGE/out/test_results.json に結果を書き出す
// 使い方: tool4d --startup-method=Test_Headless （--dataless は付けない。実データファイルが必要）

var $results : Collection
$results:=New collection

// 1. シード: AppSettings が空なら FileMaker サンプル値を投入する
App_EnsureSeed
var $e : 4D.Entity
$e:=App_SettingsEntity()
$results.push(New object("name"; "seed"; "pass"; ($e.companyName="〇〇動物病院") & ($e.waitMinutes=5)))

// 2. 受付番号の連番発行
Recep_Reset
var $n1 : Text
var $n2 : Text
var $n3 : Text
$n1:=Recep_Issue
$n2:=Recep_Issue
$n3:=Recep_Issue
$results.push(New object("name"; "issue_sequence"; "pass"; ($n1="001") & ($n2="002") & ($n3="003")))

// 3. 掲示板の状態（ご案内中=先頭の待ち番号、待ち組数、予想待ち時間）
var $stats : Object
$stats:=Recep_Stats()
$results.push(New object("name"; "stats_waiting"; "pass"; ($stats.currentNumber="001") & ($stats.waitingCount="3 組") & ($stats.waitTime="15 分") & ($stats.rows.length=3)))

// 4. 受付済み: 先頭を処理済みにすると、ご案内中は次の番号へ進む
Recep_MarkDone($stats.rows[0].ID)
$stats:=Recep_Stats()
$results.push(New object("name"; "markDone"; "pass"; ($stats.currentNumber="002") & ($stats.rows[0].status="済") & ($stats.waitingCount="2 組")))

// 5. リセット: 全レコード削除でご案内中は「--」に戻る
Recep_Reset
$stats:=Recep_Stats()
$results.push(New object("name"; "reset"; "pass"; ($stats.rows.length=0) & ($stats.currentNumber="--")))

// 6. 受付票PDF: 印刷設定が有効のとき新規受付でPDFが出る
App_EnsureSeed
$e:=App_SettingsEntity()
$e.printTicket:=True
$e.save()
var $issued : Text
$issued:=Recep_Issue
Recep_PrintTicket($issued)
var $pdf : 4D.File
$pdf:=Folder("/PACKAGE/Data/Tickets").file("受付票_"+$issued+".pdf")
$results.push(New object("name"; "ticket_pdf"; "pass"; $pdf.exists))

// 7. 設定保存の往復
var $mirror : Object
$entity:=App_SettingsEntity()
$mirror:=Settings_Mirror($entity)
$mirror.companyName:="テスト動物病院"
$mirror.waitMinutes:=7
Settings_Save($mirror; $entity)
$entity:=App_SettingsEntity()
$results.push(New object("name"; "settings_save"; "pass"; ($entity.companyName="テスト動物病院") & ($entity.waitMinutes=7)))

// 後片付け: 初期値へ戻し、受付レコードを空にする
$entity.companyName:="〇〇動物病院"
$entity.waitMinutes:=5
$entity.save()
Recep_Reset

// 報告
var $ok : Boolean
$ok:=True
var $r : Object
For each ($r; $results)
	LOG EVENT(Into system standard outputs; "[TEST] "+$r.name+": "+Choose($r.pass; "PASS"; "FAIL")+Char(Line feed))
	If (Not($r.pass))
		$ok:=False
	End if
End for each

Folder("/PACKAGE/out").create()
File("/PACKAGE/out/test_results.json").setText(JSON Stringify(New object("ok"; $ok; "results"; $results); *))
LOG EVENT(Into system standard outputs; "[TESTS] "+Choose($ok; "ALL PASS"; "FAILURES")+Char(Line feed))
QUIT 4D
