# WebDataGrid: JavaScript でテンプレート列の要素を取得する

WebDataGrid のテンプレート列 (`TemplateDataField`) に置いた `WebNumericEditor` の要素を、JavaScript で取得するサンプルです。
`$find("WebDataGrid1")` から行とセルを取り出し、セルの `get_element()` が返す要素の子要素として、テンプレート内のコントロールを参照します。

詳しい解説は、KB 記事「[WebDataGrid: JavaScript でテンプレート列の要素を取得する](https://kb.jp.infragistics.com/?p=7231)」を参照してください。

## ポイント

- [Default.aspx](Default.aspx): `getTemplate()` が、インデックス 2 の行 (3 行目) の `Template1` 列のセルから、テンプレート内のコントロールの要素を取り出します。`Template1` 列の `ItemTemplate` に `WebNumericEditor` を置いています。
- [Default.aspx.cs](Default.aspx.cs): グリッドにバインドするデータ (`DataTable`) を作り、Session に保持します。

## 実行方法

Visual Studio で、このフォルダーを Web サイトとして開いて実行してください (Web サイト形式のため、ソリューションファイルはありません)。
ターゲットフレームワークは .NET Framework 4.5 です。Infragistics の ASP.NET コントロール (バージョン 16.2) がインストールされている必要があります。

## ライセンス

このリポジトリは Unlicense で公開されています。詳細は [LICENSE](LICENSE) を参照してください。
