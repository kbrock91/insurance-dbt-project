with source as (
  select * from {{ ref('claims') }}
),
typed as (
  select
    cast(claim_key as varchar) || '_new' as claim_id,
    cast(policy_key as varchar) as policy_id,
    cast(report_date as date) as report_date,
    cast(incident_date as date) as incident_date,
    lower(trim(claim_status)) as claim_status,
    initcap(trim(claim_cause)) as claim_cause,
    cast(loss_amount as decimal(18,2)) as loss_amount,
    'unused_again_not_null' as unused_column,
    'another' as not_used_col,
    'yet_again' as not_used_col_2,
    'yay' as new_cols

      from source
)
select * from typed
