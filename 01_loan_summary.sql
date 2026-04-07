-- 1. Clean up existing objects to ensure a fresh build
DROP VIEW IF EXISTS v_loan_summary;

-- 2. Create a standardized view for Portfolio Analysis
-- This view enhances raw data with key banking risk metrics
CREATE VIEW v_loan_summary AS
SELECT 
    *,
    -- Asset Quality Classification based on Days Past Due (DPD)
    -- Following TFRS9 / Bank of Thailand (BOT) standard stages
    CASE 
        WHEN DPD <= 0 THEN 'Normal (S1)'
        WHEN DPD BETWEEN 1 AND 30 THEN 'Special Mention (S1)'
        WHEN DPD BETWEEN 31 AND 90 THEN 'Sub-Standard (S2)'
        ELSE 'NPL (S3)' 
    END AS Risk_Rating,
    
    -- Credit Utilization Rate calculation
    -- Logic: (Current Balance / Approved Limit) * 100
    -- Use CAST to ensure floating point precision for percentage calculation
    ROUND((CAST(Outstanding_Balance AS FLOAT) / Approval_Limit) * 100, 2) AS Util_Rate
FROM thai_bank_loan_portfolio;