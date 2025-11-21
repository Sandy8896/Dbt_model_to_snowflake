with source as (

    select * 
    from {{ source('test', 'employee') }}

),

renamed as (

    select
        cast(emp_id as integer)                                as emp_id,
        initcap(trim(first_name))                              as first_name,
        initcap(trim(last_name))                               as last_name,
        cast(dept_id as integer)                               as dept_id,
        trim(job_title)                                        as job_title,
        cast(salary as numeric(10,2))                          as salary,
        cast(hire_date as date)                                as hire_date,
        lower(trim(email))                                     as email,
        upper(trim(status))                                    as status
    from source

)

select * from renamed
