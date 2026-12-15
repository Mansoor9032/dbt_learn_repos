WITH ranked_claims as(
    select 
        claim_id,
        employee_id,
        claim_date,
        expense_type,
        claimed_amount,
        currency,
        approval_status,
        approver_id,
        ROW_NUMBER() OVER (PARTITION BY claim_id ORDER BY claim_date DESC) as rn
    from RAW.PUBLIC.EXPENSE_CLAIMS

)

select 
    claim_id,
    employee_id,
    claim_date,
    UPPER(expense_type) as expense_type,
    claimed_amount,
    currency,
    LOWER(approval_status) as approval_status,
    approver_id
from ranked_claims
where rn = 1