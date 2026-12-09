select * from {{ ref('stg_economy_watchers_source_file') }}
order by source_url
