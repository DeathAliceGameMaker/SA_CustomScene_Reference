# SA_CustomScene_Reference
RPGツクールMZ用プラグイン「SA_CustomScene」の日本語機能リファレンスです。[公開サイト](https://deathalicegamemaker.github.io/SA_CustomScene_Reference/)では、目的別索引、タイプ別のページ、サイト内検索から設定を探せます。

## Windowsでの初回セットアップ

Python 3.11以上を使用します。動作確認環境はPython 3.12です。このフォルダで `setup.bat` を実行すると、専用の仮想環境 `.venv` に必要なライブラリが入り、初回のみ `reference.local.toml` が作成されます。Pythonが標準のコマンドで見つからない場合は、環境変数 `REFERENCE_PYTHON` に利用する python.exe のパスを指定してから実行してください。

## Excelの場所を設定する

`reference.local.toml` の `[reference]` にある `workbook` を、原本の場所に合わせます。相対パスは設定ファイルの場所が基準です。Windowsのパスにはスラッシュを使えます。

```toml
[reference]
workbook = "../../output/SA_CustomScene_機能リファレンス.xlsx"
```

個別に指定する場合は `.venv\Scripts\python.exe generate_reference.py --workbook "原本のパス"` を使います。Excel原本と個人用設定はリポジトリの外またはGitの管理対象外に置きます。

## 更新とプレビュー

1. 原本を保存した後、`generate.bat` を実行します。シート別の読込行数、リンク数、警告、生成したページが表示されます。警告には未掲載のセル注釈や画像、計算しない数式などが含まれるため、公開前に確認してください。
2. `preview.bat` を実行し、ブラウザーで [ローカルプレビュー](http://127.0.0.1:8000/) を開きます。終了は Ctrl+C です。
3. `build.bat` を実行します。リンクやナビゲーションを含む厳格モードの検証に成功すると、公開用HTMLが `site/` に生成されます。

## ページの管理

| 場所 | 用途 |
| --- | --- |
| `docs/index.md`、`docs/reference/` | Excelから生成する索引・機能別ページ。設定の修正はExcelで行います。 |
| `generated-nav.yml` | シート構成、ページ順、原本に記されたバージョンから生成します。 |
| `docs/manual/` | 手動チュートリアルの追加先。Markdownを置いて再生成するとナビゲーションに入ります。 |
| `docs/assets/` | 手動管理の画像の追加先。手動ページから相対パスで参照します。 |
| `mkdocs.yml`、`overrides/` | サイトの日本語表示、検索、配色、バージョン表示を管理します。 |

変換には共通の7列の見出しを使います。新しいシートにも同じ列名を用意してください。同名の項目には原本の行ごとにページ内リンクが付きます。空セルは「（セルは空白）」と表示し、原本に書かれた「空欄」「未設定」や値の 0、false と区別します。

## GitHub Pagesへの公開

リポジトリの **Settings → Pages → Build and deployment → Source** で **GitHub Actions** を選択します。本リポジトリでは設定済みです。

GitHub Desktopで差分を確認し、生成したMarkdownと `generated-nav.yml` をサイト設定とともに main にコミットして **Push origin** を実行します。**Actions → Publish reference** でビルドとデプロイの成否を確認できます。成功後は上記の公開サイトを開いてください。GitHub Actionsは登録済みのMarkdownを使用するため、サーバーにExcel原本を渡す必要はありません。
