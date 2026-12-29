---
$schema: https://fdl.queria.io/schemas/table/v1.json
table: national_accounts.gdp_expenditure_quarterly
title:
  ja: 国内総生産（支出側）と各需要項目
  en: Gross domestic product (expenditure approach) and demand components
description:
  ja: |-
    内閣府の四半期別 GDP 速報の、国内総生産（支出側）と各需要項目です。最新の速報の名目・実質の実額とデフレーターを、四半期・年度・暦年で収録します。1 行が 1 項目の 1 期です。

    - measure で名目（nominal）・実質（real）・デフレーター（deflator）を、adjustment で原系列（original）と季節調整系列（seasonally_adjusted）を、frequency で四半期・年度・暦年を選びます。年度と暦年は原系列だけです
    - 季節調整系列の実額は年率で表示しています（四半期の値を 4 倍した水準）。原系列の四半期の実額は年率ではありません
    - item は「民間最終消費支出 > 家計最終消費支出」のように、統計表の見出しの階層を「 > 」で連結したものです。合計と内訳の行が並んでいるので、合計すると重複します

    そのほかの注意は、このテーブルのガイドにあります。
  en: |-
    Gross domestic product (expenditure approach) and its demand components from the Quarterly Estimates of GDP by the Cabinet Office. It holds the nominal and real amounts and the deflators of the latest release, by quarter, fiscal year, and calendar year. Each row is one item in one period.

    - Select nominal, real, or deflator with measure, original or seasonally adjusted series with adjustment, and quarter, fiscal year, or calendar year with frequency. Fiscal-year and calendar-year values are original series only
    - Amounts in the seasonally adjusted series are shown at annual rates (the quarterly value multiplied by 4). Quarterly amounts in the original series are not annualized
    - item is the hierarchy of headings in the statistical table joined with " > ", as in "民間最終消費支出 > 家計最終消費支出". Totals and components appear as separate rows, so summing them double counts

    Other notes are in the guide for this table.
primary_key: [measure, adjustment, frequency, period_start_date, item]
sources: [files_sokuhou]
columns:
  - name: release
    title:
      ja: 速報
      en: Preliminary report
    description:
      ja: 収録した速報。例：2026年4-6月期2次速報値
      en: 'Preliminary release included. Example: 2nd preliminary figures for April-June 2026'
  - name: release_date
    title:
      ja: 公表日
      en: Publication date
  - name: measure
    title:
      ja: 系列
      en: Series
    description:
      ja: nominal（名目）・real（実質）・deflator（デフレーター）
      en: nominal, real, deflator
    dimension: categorical
  - name: adjustment
    title:
      ja: 季節調整
      en: Seasonal adjustment
    description:
      ja: original（原系列）・seasonally_adjusted（季節調整系列）
      en: original (original series), seasonally_adjusted (seasonally adjusted series)
    dimension: categorical
  - name: frequency
    title:
      ja: 周期
      en: Cycle
    description:
      ja: quarter（四半期）・fiscal_year（年度、4 月から翌年 3 月）・calendar_year（暦年）
      en: quarter, fiscal_year (month 4 to month 3 of the following year), calendar_year
    dimension: categorical
  - name: year
    title:
      ja: 年
      en: Year
    description:
      ja: 四半期と暦年は暦年、年度は年度の始まる年
      en: Calendar year for quarters and calendar years; starting year for fiscal years
  - name: quarter
    title:
      ja: 四半期
      en: Quarter
    description:
      ja: 1 が 1-3 月期、4 が 10-12 月期。年度と暦年は NULL
      en: 1 is the quarter of months 1-3, 4 is the quarter of months 10-12. NULL for fiscal and calendar years
  - name: period_start_date
    title:
      ja: 期の初日
      en: First day of period
    description:
      ja: 四半期はその期の最初の月の 1 日、年度は 4 月 1 日、暦年は 1 月 1 日
      en: For quarters, the 1st day of the first month of the period; for fiscal years, April 1; for calendar years, January 1
  - name: item
    title:
      ja: 項目
      en: Item
    description:
      ja: 統計表の見出しの階層を「 > 」で連結したもの。例：国内総生産(支出側)、民間最終消費支出 > 家計最終消費支出、財貨・サービス > 輸出
      en: Heading hierarchy of the statistical table joined with " > ". E.g. "国内総生産(支出側)" (gross domestic product, expenditure side), "民間最終消費支出 > 家計最終消費支出" (private final consumption expenditure > household final consumption expenditure), "財貨・サービス > 輸出" (goods and services > exports)
    dimension: categorical
  - name: item_level
    title:
      ja: 項目の階層
      en: Item hierarchy level
    description:
      ja: item の階層の深さ。1 が最上位
      en: Depth of the item hierarchy. 1 is the top level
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
      ja: 名目は 10億円、実質は「2020暦年連鎖価格、10億円」、デフレーターは「2020暦年=100」のように、統計表に書かれた単位
      en: Unit as written in the statistical table, such as "10億円" (billion yen) for nominal values, "2020暦年連鎖価格、10億円" (chained 2020 calendar year prices, billion yen) for real values, and "2020暦年=100" (calendar year 2020=100) for deflators
  - name: source_sha256
    title:
      ja: 元のファイル
      en: Source file
    description:
      ja: 値を読んだファイルの sha256。source_files の sha256 を指す
      en: sha256 of the file from which the value was read. Refers to sha256 in source_files
  - name: source_row
    title:
      ja: 元の行番号
      en: Source row number
    description:
      ja: 値を読んだ CSV の行番号（1 始まり）
      en: CSV row number from which the value was read (starting at 1)
---
# 国内総生産（支出側）と各需要項目

内閣府の四半期別 GDP 速報の、国内総生産（支出側）と各需要項目です。最新の速報の名目・実質の実額とデフレーターを、四半期・年度・暦年で収録します。1 行が 1 項目の 1 期です。

- measure で名目（nominal）・実質（real）・デフレーター（deflator）を、adjustment で原系列（original）と季節調整系列（seasonally_adjusted）を、frequency で四半期・年度・暦年を選びます。年度と暦年は原系列だけです
- 季節調整系列の実額は年率で表示しています（四半期の値を 4 倍した水準）。原系列の四半期の実額は年率ではありません
- 実質は連鎖方式で、基準年は unit に書かれています。連鎖方式のため、実質の内訳を合計しても合計に一致しません
- item は「民間最終消費支出 > 家計最終消費支出」のように、統計表の見出しの階層を「 > 」で連結したものです。合計と内訳の行が並んでいるので、合計すると重複します
- 季節調整系列は速報のたびに 1994 年まで遡って改定され、原系列も直近の数年が改定されます。release が収録した速報です
