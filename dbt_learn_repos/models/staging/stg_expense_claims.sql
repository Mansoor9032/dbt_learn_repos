
select claim_id, 
employee_id, 
claim_date, 
UPPER (expense_type) as expense_type,
claimed_amount,
currency,
LOWER(approval_status) as approval_status,
approver_id
from RAW.PUBLIC.EXPENSE_CLAIMS

-- SELECT
--     CLAIM_ID,
--     EMPLOYEE_ID,
--     CLAIM_DATE,
--     UPPER(EXPENSE_TYPE) AS EXPENSE_TYPE,
--     CLAIMED_AMOUNT,
--     CURRENCY,
--     LOWER(APPROVAL_STATUS) AS APPROVAL_STATUS,
--     APPROVER_ID
-- FROM RAW.PUBLIC.EXPENSE_CLAIMS