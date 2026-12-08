//%attributes = {"invisible":true}
// プロジェクト全体のコンパイルチェック。tool4d --dataless で実行する。
// 結果は /PACKAGE/compile.json に書き出される（4dcli スキルの定石）。
MESSAGES OFF  // コンパイラの進行状況MESSAGEがtool4d実行を中断することがある
var $r : Object
$r:=Compile project({targets: ["arm64_macOS_lib"; "x86_64_generic"]})
File("/PACKAGE/compile.json").setText(JSON Stringify($r; *))
QUIT 4D
