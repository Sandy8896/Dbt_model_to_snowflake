{{ config(
    materialized = 'table'
) }}


with emp as (
    select * from {{ ref('stg_employee') }}
),

final as (

    select
        emp_id,
        first_name,
        last_name,
        first_name || ' ' || last_name           as full_name,
        dept_id,
        job_title,
        salary,
        hire_date,

        datediff(year, hire_date, current_date)  as experience_years,

        case 
            when salary > 90000 then 'High'
            when salary between 50000 and 90000 then 'Medium'
            else 'Low'
        end as salary_band,

        email,
        status
    from emp
)

select * from final
