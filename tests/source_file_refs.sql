-- 統計表から作ったテーブルの source_sha256 が、どれも同じスキーマの source_files の sha256 を指す
select distinct 'national_accounts.gross_domestic_product_expenditure_quarterly' as table_name, source_sha256 from {{ ref('gross_domestic_product_expenditure_quarterly') }}
where source_sha256 not in (select sha256 from {{ ref('national_accounts_source_files') }})
union all
select distinct 'prefectural_accounts.indicators_by_prefecture_annual', source_sha256 from {{ ref('indicators_by_prefecture_annual') }}
where source_sha256 not in (select sha256 from {{ ref('prefectural_accounts_source_files') }})
union all
select distinct 'economy_watchers.diffusion_indexes_by_region_monthly', source_sha256 from {{ ref('diffusion_indexes_by_region_monthly') }}
where source_sha256 not in (select sha256 from {{ ref('economy_watchers_source_files') }})
union all
select distinct 'economy_watchers.comments', source_sha256 from {{ ref('comments') }}
where source_sha256 not in (select sha256 from {{ ref('economy_watchers_source_files') }})
