{{config( materialized='view'  )}}

select 1 as id, 'krb' as initials, 'new' as new_col, 'again' as new_new
