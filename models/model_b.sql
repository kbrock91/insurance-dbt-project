with all_columns as (select * from {{ ref('model_a') }})

select id  from all_columns