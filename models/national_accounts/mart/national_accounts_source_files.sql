select * from {{ ref('stg_sna_source_file') }}
order by source_url
