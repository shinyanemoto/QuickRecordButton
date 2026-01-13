# QuickRecordButton

macOSのメニューバーから標準の画面収録UI（⌘⇧5）を即座に呼び出すための軽量アプリです。

## 特徴
- メニューバー常駐型の最小アプリ
- アイコンをクリックするだけで画面収録コントロールを表示
- 追加設定なしのシンプル設計
- Dockに表示されないバックグラウンド・エージェント形式

## ビルド・実行手順

### 方法1: Xcodeを使用する (推奨)
1. Xcodeを開き、「Open existing project」からこのディレクトリの `Package.swift` を選択します。
2. ターゲットを `QuickRecordButton` に設定し、ビルド（⌘R）します。
3. `LSUIElement` (Dock非表示) の設定を有効にするには、Xcodeのプロジェクト設定からではなく、生成された `Info.plist` がビルドに含まれていることを確認してください。

### 方法2: ターミナルでビルドする (Objective-C版)
現在の環境でSwiftのビルドエラーが出る場合は、以下のコマンドでコンパイルできます。
```bash
clang -fobjc-arc main.m -o QuickRecordButton.app/Contents/MacOS/QuickRecordButton -framework Cocoa -framework ApplicationServices
```
2. 生成された `QuickRecordButton.app` を開きます。
   ```bash
   open QuickRecordButton.app
   ```

## 初回起動時の設定（アクセシビリティ権限）

このアプリは「キーボードショートカット（⌘⇧5）を擬似的に送信する」ことで画面収録UIを表示します。そのため、初回起動時に**アクセシビリティ権限**の許可が必要です。

1. アプリを起動し、メニューバーのアイコン（録画マーク）をクリックします。
2. 権限がない場合、案内ダイアログが表示されます。
3. 「システム設定を開く」をクリックします。
4. 「システム設定 > プライバシーとセキュリティ > アクセシビリティ」が開くので、リストから `QuickRecordButton` を探し、トグルを **オン** にしてください。
   - リストにない場合は、`QuickRecordButton.app` をリストにドラッグ＆ドロップしてください。

## 使い方
- メニューバーのアイコンをクリック：画面収録UIを表示
- 終了：アクティビティモニタ等から終了するか、ログアウト時に終了します。（最小実装のため終了メニューはありません）
