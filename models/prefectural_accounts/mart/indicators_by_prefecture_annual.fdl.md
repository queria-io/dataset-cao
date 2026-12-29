---
$schema: https://fdl.queria.io/schemas/table/v1.json
table: prefectural_accounts.indicators_by_prefecture_annual
title:
  ja: 県民経済計算
  en: Prefectural accounts
description:
  ja: '内閣府の県民経済計算です。最新の公表の総括表と主要系列表を収録します。1 行が 1 表の 1 項目・1 地域・1 年度です。


    - table_kind が summary の行は総括表で、県内総生産・県民所得・1 人当たり県民所得・総人口・県内就業者数など 11 の指標を 1 表ずつ持ちます。指標の名前は
    table_title にあり、item は NULL です

    - table_kind が main_series の行は主要系列表で、経済活動別県内総生産（名目・実質）、県民所得、県内総生産（支出側、名目・実質）の
    5 表を持ちます。item は「製造業 > 食料品」のように、統計表の見出しの階層を「 > 」で連結したものです。合計と内訳の行が並んでいるので、合計すると重複します

    - 地域は都道府県（prefecture）のほか、全県計（national）、地域ブロック（block）、政令指定都市（designated_city）の行があります。政令指定都市は値を公表している市だけ値があります


    そのほかの注意は、このテーブルのガイドにあります。'
  en: 'The Annual Report on Prefectural Accounts by the Cabinet Office. It holds the
    summary tables and the main series tables of the latest release. Each row is one
    item of one table for one area in one fiscal year.


    - Rows with table_kind = summary come from the summary tables, one table for each
    of 11 indicators including gross prefectural product, prefectural income, per
    capita prefectural income, total population, and the number of persons employed
    in the prefecture. The indicator name is in table_title, and item is NULL

    - Rows with table_kind = main_series come from the main series tables: gross prefectural
    product by economic activity (nominal and real), prefectural income, and gross
    prefectural product (expenditure approach, nominal and real), five tables in total.
    item is the hierarchy of headings in the statistical table joined with " > ",
    as in "製造業 > 食料品". Totals and components appear as separate rows, so summing them
    double counts

    - Areas are prefectures (prefecture), and also the sum of all prefectures (national),
    regional blocks (block), and designated cities (designated_city). Designated cities
    have values only for the cities that publish them


    Other notes are in the guide for this table.'
sources:
- files_kenmin
columns:
- name: release
  title:
    ja: 公表
    en: Publication
  description:
    ja: 収録した公表の最新年度。例：2023年度
    en: 'Latest fiscal year of the publications included. Example: FY2023'
- name: table_kind
  title:
    ja: 表の種類
    en: Table type
  description:
    ja: summary（総括表）・main_series（主要系列表）
    en: summary (summary table), main_series (main series table)
  dimension: categorical
- name: table_number
  title:
    ja: 表番号
    en: Table number
  description:
    ja: 総括表・主要系列表それぞれの中の番号
    en: Number within each of the summary tables and main series tables
- name: table_title
  title:
    ja: 表題
    en: Title
  description:
    ja: 統計表の表題（括弧と数字は半角）。例：県内総生産(生産側、名目)※支出側も同じ、1人当たり県民所得、経済活動別県内総生産(名目)
    en: Title of the statistical table (parentheses and digits are half-width). E.g.
      "県内総生産(生産側、名目)※支出側も同じ" (gross prefectural product, production side, nominal;
      same for expenditure side), "1人当たり県民所得" (per capita prefectural income), "経済活動別県内総生産(名目)"
      (gross prefectural product by economic activity, nominal)
  dimension: categorical
- name: item
  title:
    ja: 項目
    en: Item
  description:
    ja: 主要系列表の見出しの階層を「 > 」で連結したもの。総括表の行は NULL
    en: Heading hierarchy of the main series table joined with " > ". NULL for summary
      table rows
  dimension: categorical
- name: item_level
  title:
    ja: 項目の階層
    en: Item hierarchy level
  description:
    ja: item の階層の深さ。1 が最上位。総括表の行は 0
    en: Depth of the item hierarchy. 1 is the top level. Rows of the summary table
      are 0
- name: area_type
  title:
    ja: 地域の種類
    en: Area type
  description:
    ja: prefecture（都道府県）・national（全県計）・block（地域ブロック）・designated_city（政令指定都市）
    en: prefecture, national (total of all prefectures), block (regional block), designated_city
  dimension: categorical
- name: area_name
  title:
    ja: 地域名
    en: Area name
- name: prefecture_code
  title:
    ja: 都道府県コード
    en: Prefecture code
  description:
    ja: 2 桁（JIS X 0401）。都道府県の行だけ
    en: 2 digits (JIS X 0401). Only prefecture rows
  entity: jp.prefecture
- name: local_government_code
  title:
    ja: 全国地方公共団体コード
    en: Local government code
  description:
    ja: 6 桁の全国地方公共団体コード。政令指定都市の行だけ
    en: 6-digit local government code. Only rows of designated cities
  entity: jp.city
- name: fiscal_year
  title:
    ja: 年度
    en: Fiscal year
- name: value
  title:
    ja: 値
    en: Value
  description:
    ja: 単位は unit
    en: The unit is unit
- name: unit
  title:
    ja: 単位
    en: Unit
  description:
    ja: 100万円・千円・人。デフレーターは NULL
    en: Million yen, thousand yen or persons. Deflators are NULL
- name: source_sha256
  title:
    ja: 元のファイル
    en: Source file
  description:
    ja: 値を読んだファイルの sha256。source_files の sha256 を指す
    en: sha256 of the file from which the value was read. Refers to sha256 in source_files
- name: source_sheet
  title:
    ja: 元のシート
    en: Source sheet
  description:
    ja: 値を読んだ Excel のシート名
    en: Excel sheet name from which the value was read
- name: source_row
  title:
    ja: 元の行番号
    en: Source row number
  description:
    ja: 値を読んだ Excel の行番号（1 始まり）
    en: Excel row number from which the value was read (starting at 1)
---
# 県民経済計算

内閣府の県民経済計算です。最新の公表の総括表と主要系列表を収録します。1 行が 1 表の 1 項目・1 地域・1 年度です。

- table_kind が summary の行は総括表で、県内総生産・県民所得・1 人当たり県民所得・総人口・県内就業者数など 11 の指標を 1 表ずつ持ちます。指標の名前は table_title にあり、item は NULL です
- table_kind が main_series の行は主要系列表で、経済活動別県内総生産（名目・実質）、県民所得、県内総生産（支出側、名目・実質）の 5 表を持ちます。item は「製造業 > 食料品」のように、統計表の見出しの階層を「 > 」で連結したものです。合計と内訳の行が並んでいるので、合計すると重複します
- 地域は都道府県（prefecture）のほか、全県計（national）、地域ブロック（block）、政令指定都市（designated_city）の行があります。政令指定都市は値を公表している市だけ値があります
- 実質は連鎖方式で、基準年は table_title に書かれています。連鎖方式のため、実質の内訳を合計しても合計に一致しません
- 秘匿（x）や該当なし（-）の値は行がありません
- 県民経済計算は公表のたびに過去の年度まで遡って改定されます。release が収録した公表です
