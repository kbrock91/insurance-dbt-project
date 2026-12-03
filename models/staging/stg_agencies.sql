with source as (
  select * from {{ source('raw_insurance', 'agencies') }}
),
renamed as (
  select
    cast(agency_key as varchar) as agency_id,
    trim(name) as agency_name,
    trim(region) as region,
    lower(trim(email)) as email,
    trim(phone) as phone,
    initcap(trim(channel_type)) as channel_type,
    '{{ invocation_id }}' as inv_id
  from source
)
select * from renamed