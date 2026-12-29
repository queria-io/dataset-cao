---
$schema: https://fdl.queria.io/schemas/table/v1.json
table: economy_watchers.diffusion_indexes_by_region_monthly
title:
  ja: 景気ウォッチャー調査 DI
  en: Economy Watchers Survey diffusion indexes
description:
  ja: |-
    内閣府の景気ウォッチャー調査の DI（景気の現状判断・先行き判断）の推移です。1 行が 1 系列の 1 か月です。

    - adjustment が seasonally_adjusted の行は季節調整値で、全国の分野別（2002 年 1 月から）と地域別の合計を持ちます。original の行は原数値で、全国の分野・業種別（2000 年 1 月から）と、地域別の合計・家計動向関連（2000 年 10 月から）を持ちます
    - judgment は current（現状判断、3 か月前と比較した方向性）、outlook（先行き判断、2〜3 か月先の方向性）、current_level（現状判断の水準）です
    - 全国の行は region が 全国 です。field が 合計 の行は家計動向関連・企業動向関連・雇用関連を合わせた値です。sector は業種で、分野全体の行は NULL です

    そのほかの注意は、このテーブルのガイドにあります。
  en: |-
    Time series of the diffusion indexes (DI) of the Cabinet Office Economy Watchers Survey, for current conditions and future outlook. Each row is one series in one month.

    - Rows with adjustment = seasonally_adjusted are seasonally adjusted values, with national figures by field (from January 2002) and regional totals. Rows with original are unadjusted values, with national figures by field and industry (from January 2000) and regional totals and household activity (from October 2000)
    - judgment is current (current conditions, direction compared with three months earlier), outlook (future outlook, direction two to three months ahead), or current_level (level of current conditions)
    - Rows for the whole country have region 全国. Rows with field 合計 combine household activity, business activity, and employment. sector is the industry, and is NULL for rows covering a whole field

    Other notes are in the guide for this table.
sources: [watcher_menu]
columns:
  - name: adjustment
    title:
      ja: 季節調整
      en: Seasonal adjustment
    description:
      ja: seasonally_adjusted（季節調整値）・original（原数値）
      en: seasonally_adjusted (seasonally adjusted value), original (original value)
    dimension: categorical
  - name: judgment
    title:
      ja: 判断
      en: Judgment
    description:
      ja: current（現状判断・方向性）・outlook（先行き判断・方向性）・current_level（現状判断・水準）
      en: current (current conditions assessment, direction), outlook (future conditions assessment, direction), current_level (current conditions assessment, level)
    dimension: categorical
  - name: survey_month
    title:
      ja: 調査月
      en: Survey month
    description:
      ja: 調査した月の 1 日。公表は翌月
      en: 1st day of the survey month. Published the following month
  - name: region
    title:
      ja: 地域
      en: Area
    description:
      ja: 全国・北海道・東北・北関東・南関東・東京都・甲信越・東海・北陸・近畿・中国・四国・九州・沖縄など。関東は北関東と南関東を、南関東は東京都を含みます
      en: Nationwide, Hokkaido, Tohoku, North Kanto, South Kanto, Tokyo, Koshinetsu, Tokai, Hokuriku, Kinki, Chugoku, Shikoku, Kyushu, Okinawa, etc. Kanto includes North Kanto and South Kanto, and South Kanto includes Tokyo
  - name: field
    title:
      ja: 分野
      en: Field
    description:
      ja: 合計・家計動向関連・企業動向関連・雇用関連
      en: Total, household activity-related, corporate activity-related, employment-related
    dimension: categorical
  - name: sector
    title:
      ja: 業種
      en: Industry
    description:
      ja: 小売関連・飲食関連・百貨店・製造業など。小売関連と、その中の百貨店などの行が並びます。分野全体の行は NULL
      en: Retail-related, food service-related, department stores, manufacturing, etc. Rows for retail-related and, within it, department stores, etc. are listed. NULL for whole-field rows
    dimension: categorical
  - name: diffusion_index
    title: DI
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
# 景気ウォッチャー調査 DI

内閣府の景気ウォッチャー調査の DI（景気の現状判断・先行き判断）の推移です。1 行が 1 系列の 1 か月です。

- adjustment が seasonally_adjusted の行は季節調整値で、全国の分野別（2002 年 1 月から）と地域別の合計を持ちます。original の行は原数値で、全国の分野・業種別（2000 年 1 月から）と、地域別の合計・家計動向関連（2000 年 10 月から）を持ちます
- judgment は current（現状判断、3 か月前と比較した方向性）、outlook（先行き判断、2〜3 か月先の方向性）、current_level（現状判断の水準）です
- DI は 5 段階の回答に点数（良くなっている 1、やや良くなっている 0.75、変わらない 0.5、やや悪くなっている 0.25、悪くなっている 0）を付けて、構成比を掛けて合計したものです。50 が横ばいを表します
- 全国の行は region が 全国 です。field が 合計 の行は家計動向関連・企業動向関連・雇用関連を合わせた値です。sector は業種で、分野全体の行は NULL です
- 季節調整値は年に一度遡って改定されます
