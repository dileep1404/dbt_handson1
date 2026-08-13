with cte as (
    select * from {{source("fivetran_src","employee_fivetran")}}
)

select emp_no as employee_no, emp_name as employee_name from cte