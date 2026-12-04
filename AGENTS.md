# リファレンスの保守方針

- 機能仕様は公開リポジトリ外のExcel原本に従い、項目名、条件、例、値を照合する。
- 設定項目を変更したら、原本の更新後に `generate.bat` を実行する。
- `docs/index.md`、`docs/reference/` の生成ページ、`generated-nav.yml` は直接編集しない。
- 手動チュートリアルは `docs/manual/`、追加画像は `docs/assets/` で管理する。自動生成の対象外とする。
- `build.bat` で厳格なビルドテストを行う。
- Excel、プラグイン本体、開発用内部資料、仮想環境、ローカル設定、ビルド成果物を登録しない。
- コミットとプッシュはユーザーがGitHub Desktopで行う。
