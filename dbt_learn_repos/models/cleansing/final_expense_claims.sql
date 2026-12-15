WITH base as (

    select * from {{ ref('stg_ranked_claims')}}
),

dq_check as (
    select *,
        case
            when{{ check_null_condition(['claim_id', 'employee_id', 'claimed_amount'])}} then 'FAIL'
            ELSE 'PASS'
            end as dq_status,
            case
                 when claimed_amount > 10000 AND expense_type in ('TRAVEL', 'FOOD') then 'VIOLATION'
                 else 'OK'
            end as policy_voilation_flag
            from base

)

select 
    claim_id,
    employee_id,
    claim_date,
    expense_type,
    claimed_amount,
    currency,
    approval_status,
    approver_id
from dq_check
where dq_status = 'PASS'