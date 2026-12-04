{{ config(
    materialized='incremental',
    incremental_strategy='merge',
    unique_key='claim_key'
) }}

with recent_open_claims as (
  select
    claim_key,
    policy_id,
    report_date,
    incident_date,
    claim_status,
    claim_cause,
    loss_amount,
    total_payout_amount,
    outstanding_amount, 
    'new' as new
  from {{ ref('fct_claims') }}
  where is_open = true
    and report_date >= dateadd(day, -30, current_date())
    {% if is_incremental() %}
    and report_date >= (
      select coalesce(max(report_date), '1900-01-01'::date)
      from {{ this }}
    )
    {% endif %}
)
select * from recent_open_claims
