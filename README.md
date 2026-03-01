# Wand Relics

## 概要

6種の魔法の杖をフィールドのチェストから拾い、納品チェストに届けた数を競うゲームデータパックです。各杖は固有の能力を持ち、他プレイヤーを妨害しながら自分の納品数を積み上げます。全6本の納品が完了した時点でゲームが終了し、最多納品者の勝利となります。

## 動作環境

- **Minecraft Java Edition 1.21.11**（データパック形式 94.1）

## プレイ人数

1〜8人

## 杖の種類

| 杖 | 効果 |
|---|---|
| 炎の杖 | 右クリックでファイアボールを放つ |
| 風の杖 | 右クリックでウィンドチャージを射出する |
| 雷の杖 | 右クリックで周囲にランダムな落雷を引き起こす |
| 入れ替わりの杖 | 右クリックで視線方向の相手と位置を入れ替える |
| クイズの杖 | 右クリックでランダムなプレイヤーにクイズを出題する。不正解・時間切れで吐き気のペナルティ |
| 反射の杖 | 持っていると受けたダメージを攻撃者に跳ね返す |


## インストール

1. このフォルダをワールドの `datapacks/` ディレクトリに配置します
2. ゲーム内で `/reload` を実行します

## パラメーター

`data/wand_relics/function/load/define_constants.mcfunction` の以下の値を変更することで動作を調整できます。

| パラメーター | 初期値 | 説明 |
|---|---|---|
| `#world_border_size` | 301 | ワールドボーダーのサイズ（ブロック数）。杖のチェストはこのサイズの範囲内にランダムに配置されます |
| `#debug_mode` | 0 | 1のとき `send_command_feedback` が有効になります |

## セットアップ手順

ゲームを開始する前に、オペレーターが以下の手順でフィールドを準備します。

### 1. 台座の設置

各杖の台座を置きたい場所で、正面を向けたい方向を向いて以下のコマンドを実行します。6種すべての台座を設置する必要があります。

```
/function wand_relics:macro/setting/set_wand_stand {item_id:"fire_wand"}
/function wand_relics:macro/setting/set_wand_stand {item_id:"wind_wand"}
/function wand_relics:macro/setting/set_wand_stand {item_id:"thunder_wand"}
/function wand_relics:macro/setting/set_wand_stand {item_id:"swap_wand"}
/function wand_relics:macro/setting/set_wand_stand {item_id:"quiz_wand"}
/function wand_relics:macro/setting/set_wand_stand {item_id:"reflection_wand"}
```

### 2. 納品チェストの設置

納品チェストを置きたいブロックの方向を向いて、以下のコマンドを実行します。

```
/function wand_relics:feature/setting/set_delivery_chest
```

納品チェストを撤去する場合は、以下のコマンドを実行します。

```
/function wand_relics:feature/setting/remove_delivery_chest
```

### 3. ゲーム開始

全プレイヤーが揃ったら、以下のコマンドを実行します。

```
/function wand_relics:start
```

実行時に以下のチェックが行われます。不足している場合はチャットにエラーメッセージが表示されます。

- 納品チェストが設置されていること
- 台座が6つすべて設置されていること
- プレイヤー数が8人以下であること

チェックを通過すると、ワールドボーダーが原点を中心に設定され、フィールドの各所にランダムな位置で各杖のチェストが出現し、ゲームが始まります。


## ファイル構成

```
data/wand_relics/
├── function/
│   ├── load/          # データパックロード時の初期化（定数・変数・クイズ等の定義）
│   ├── tick/          # 毎tick実行（イベント監視・タイマー管理）
│   ├── feature/       # 各機能の処理（ゲーム開始・杖使用・納品・設定）
│   ├── macro/         # マクロ関数（引数を受け取って動作する汎用処理）
│   └── utils/         # ユーティリティ（乱数生成・方向取得・ブロック設置等）
└── loot_table/
    └── items/         # 各杖のルートテーブル（炎・風・雷・入れ替わり・クイズ・反射）
```

## ライセンス

© 2026 Miz — [MIT License](LICENSE)
