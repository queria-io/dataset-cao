-- 1 項目の 1 期は 1 行
select measure, adjustment, frequency, period_start_date, item, count(*) as n
from {{ ref('gross_domestic_product_expenditure_quarterly') }}
group by all
having n > 1
