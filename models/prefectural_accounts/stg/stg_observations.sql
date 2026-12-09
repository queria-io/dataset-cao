{# 県民経済計算の総括表と主要系列表を型付けする #}

select
    release,
    table_kind,
    cast(table_number as integer) as table_number,
    table_title,
    nullif(item, '') as item,
    cast(item_level as integer) as item_level,
    area_type,
    area_name,
    nullif(prefecture_code, '') as prefecture_code,
    nullif(city_code, '') as local_government_code,
    cast(fiscal_year as integer) as fiscal_year,
    cast(value as double) as value,
    nullif(unit, '') as unit,
    source_sha256,
    source_sheet,
    cast(source_row as integer) as source_row
from {{ ref('raw_observations') }}
