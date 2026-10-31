# 夜話 YOWA — GitHub Pages 公開用（PC・スマホ対応）

## GitHub Pages にアップロード
1. GitHubで新しいリポジトリを作成する。GitHub FreeのPagesでは原則publicリポジトリを利用する。
2. ZIPを**解凍**する。`index.html` がリポジトリの一番上（ルート）に来るよう、解凍後の**中身**を全部アップロードする。ZIPそのものをコミットしてもサイトにはならない。
3. `Settings → Pages → Build and deployment → Source: Deploy from a branch` を選ぶ。
4. Branchは `main`、Folderは `/(root)` を指定し保存する。
5. 表示された `https://<ユーザー名>.github.io/<リポジトリ名>/` のURLからPC/スマホで動作を確認する。反映には少し時間がかかることがある。

### 必ずまとめてアップロードするもの
```
index.html           ← この場所が重要
.nojekyll
css/site.css
js/game.js
assets/rain-cover.webp
assets/radio-cover.webp
assets/atelier-cover.webp
assets/morning-light.mp3
assets/favicon.svg
lite/*.html           ← JSが使えないプレビュー用の簡易読書版
lite/style.css
branch20.json         ← 分岐データの参照用（実行時はJSに内蔵）
```
`OPEN_PC_WINDOWS.bat` はローカルPCテスト用で、GitHub Pagesで実行されるものではない。

## Windows PCで公開前に確認
1. ZIPを全部解凍する。
2. 同じ階層の `OPEN_PC_WINDOWS.bat` をダブルクリック。
3. 開いた `http://127.0.0.1:8787/index.html` をChrome/Edgeで確認する。
4. 黒いサーバーウィンドウはプレイ中開いたままにする。Pythonがない場合は `index.html` で直接開く。

**注意:** ChatGPT内のHTMLプレビュー/一部のファイル表示アプリは、JavaScript実行を制限する。ゲームとして確認するときはPCのChrome/Edgeか、公開済みのGitHub Pages URLを利用する。

## 実装内容
* PCでは左右分割（左イラスト・右本文）、スマホでは上下配置。320〜1920pxの横幅を考慮。
* 旧版のCanvas雨、文字送り、演出切替とBGM・音量調整。**曲名は非表示**。
* 雨宿りの約束：6幕・全20の分岐イベント・5つの結末（1プレイで全20イベントを読む形式ではない）。
* 他の2作品：従来のシナリオ・各3エンディング。
* お気に入り・プレイ途中・エンディング情報はブラウザのlocalStorageへ保存。端末間の同期はない。
* JavaScript無効でも作品カードは表示。`lite/index.html` で雨宿りの約束を簡易読書可能。
* 全年齢向け試作版で、R18のCGは含まれない。将来の有料版CGは公開リポジトリに入れないこと。

## 更新・注意点
* 無料版は公開されるので、JS内の物語の全文、WebPイラスト、BGMは第三者からアクセスできる。
* BOOTHの有料完全版のデータは公開リポジトリとは別に保存する。
* 自作・許諾済みの音源とイラストだけを公開する。
* iPhone Safari実機と公開GitHub Pages上の動作は未検証。Windows/Chromiumの自動シミュレーションを実施。

## 正式公開前チェック
* 公開URLが決まったら `index.html` に canonical、`og:url`、絶対URLの `og:image` を追加する。
* `sitemap.xml` を正式URLで作成し、`robots.txt` から参照する。
* 運営者名・問い合わせ先・プライバシー方針・素材クレジットを掲載する。
* 公開先でHTTPS強制、CSP、HSTS、`X-Content-Type-Options`、`Referrer-Policy`を確認する。
* iPhone Safari、Android Chrome、キーボード操作、画面読み上げで最終確認する。

## 公開・運営情報
* GitHubリポジトリ: `https://github.com/K-YYY/yowa`
* GitHub Pages: `https://k-yyy.github.io/yowa/`
* 運営: ShiAn/DarkTriad
* 問い合わせ: `shaintales@gmail.com`
