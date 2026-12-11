# バーガータイクーン（iOSアプリ）

ハンバーガー店のチェーン経営を題材にした、経営を学べるシミュレーションゲームのiOSアプリ。

設備投資・メニュー開発・新規出店で店を大きくしていく放置型の経営ゲーム。売上だけでなく、原価（材料費）・人件費・家賃を差し引いた営業利益で経営するのが特徴で、ゲーム内の「経営レポート」では収支の内訳と損益分岐点が確認でき、「今日の経営メモ」で固定費・変動費やFLコストといった経営の基本用語を少しずつ学べる。

## 構成

- `ios/BurgerTycoonApp/` — SwiftUIシェル（WKWebViewで同梱ゲームを表示、タップ時の触覚フィードバック、放置中のローカル通知）
- `ios/BurgerTycoonApp/game/index.html` — ゲーム本体（単一HTML、セーブは端末内localStorage、外部通信なし）
- Bundle ID: `com.arbeit.burgertycoon` / iPhone専用 / iOS 17以上

## ビルド

GitHub Actions の「iOS Build Check」（署名なしビルド確認）と「iOS App Store upload」（署名・アップロード）を使う。
