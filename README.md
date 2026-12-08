# FMP_Reservation

Claris FileMaker サンプルアプリ **予約受候システム**（[jpapps 0097](https://content.claris.com/jpapps/0097)、株式会社スプラッシュ作）を 4D 21 R5 プロジェクトに移植したものです。

![reception screen](screenshots/reception.png)

## スクリーンショット

| 画面 | | |
|---|---|---|
| はじめに | [home.png](screenshots/home.png) | |
| 受付画面 | [reception.png](screenshots/reception.png) | |
| 受付管理 | [manage.png](screenshots/manage.png) | |
| 受付設定 | [settings.png](screenshots/settings.png) | |
| 受付票 | [ticket.png](screenshots/ticket.png)（[PDF](screenshots/ticket.pdf)） | |

## 機能対応

| FileMaker 版の機能 | 4D 版の実装 |
|---|---|
| 新規受付（番号発行） | 受付画面の「受付は こちらから」→ `Recep_Issue` が 3桁ゼロ埋め連番を発行 |
| ご案内中番号の表示 | 待ち状態の最小番号（`Recep_Stats`） |
| 案内済番号の表示 | リストボックス（状態 = 済 / 未） |
| 待ち時間の表示 | 待ち組数 × 設定の処理時間（分） |
| 待ち組数の表示 | `active = true` の件数 |
| 受付済み機能 | 会社ロゴ → 受付管理ウインドウ →「受付済み」 |
| 受付票印刷の設定 | 受付設定のチェックボックス（`printTicket`） |
| 受付番号リセット機能 | 受付管理ウインドウの「リセット」 |

FileMaker 版からの主な変更:

- グローバルフィールド（`gSystem` テーブル）と blank テーブルは廃止。状態は `Receptions` テーブル（1受付 = 1レコード）に持たせ、設定は単一行の `AppSettings` に持たせる。
- 印刷はダイアログを経由しない。受付票は常に `Data/Tickets/` へ PDF 出力する（自動テストとデスクトップ占有の回避）。
- FileMaker のコンテナロゴ（PUA参照トークン）は `Resources/Images/` のプレースホルダー画像に置き換え。
- 元の `.fmp12` は著作者の権利を守るためリポジトリに含めない（`fm/` は gitignore）。

## プロジェクト構成

```
Project/
  Sources/
    Catalog/          2テーブル（Receptions, AppSettings）
    DatabaseMethods/  onStartup（はじめに → 受付開始 → 受付画面）
    Forms/            home / reception / manage / settings / ticket
    Methods/          ロジック層（App_*, Recep_*, Settings_*）+ テスト用
Resources/Images/     ロゴのプレースホルダー
```

## 実行

4D 21 R5 で `Project/FMP_Reservation.4DProject` を開く。初回起動時に `AppSettings` が空なら FileMaker サンプルの初期値が投入される。

## 自動テスト

```sh
# ロジック層のヘッドレステスト（7項目、結果は out/test_results.json）
tool4d --project Project/FMP_Reservation.4DProject \
  --startup-method=Test_Headless --skip-onstartup \
  --data "$PWD/Data/data.4DD" --create-data

# コンパイルチェック（--dataless）
tool4d --project Project/FMP_Reservation.4DProject \
  --startup-method=compileTest --dataless --skip-onstartup
```

フォームのスクリーンショットは 4dcli の `dialog_screenshot_with_data` チェーン（`Test_Factory` が撮影用データを用意）で取得できる。

## ライセンス / 謝辞

オリジナルの FileMaker サンプルは Claris / 株式会社スプラッシュの著作物です。この移植は学習目的のものです。
