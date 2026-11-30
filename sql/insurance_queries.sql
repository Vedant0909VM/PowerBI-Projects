-- Executive KPI Summary (Prism Insurance Pvt. Ltd.)
SELECT
    COUNT(DISTINCT CustomerID) AS TotalPolicyholders,
    SUM(PremiumAmount) AS TotalPremiumAmount,
    SUM(CoverageAmount) AS TotalCoverageAmount,
    SUM(ClaimAmount) AS TotalClaimAmount
FROM dbo.InsuranceData;

-- Premium & Claim Breakdown by Policy Type and Claim Status
SELECT
    PolicyType,
    ClaimStatus,
    COUNT(ClaimNumber) AS ClaimCount,
    SUM(PremiumAmount) AS PremiumAmount,
    SUM(CoverageAmount) AS CoverageAmount,
    SUM(ClaimAmount) AS ClaimAmount
FROM dbo.InsuranceData
GROUP BY PolicyType, ClaimStatus;

-- Policy Lifecycle & Demographic Cohort Segmentation
SELECT
    CASE
        WHEN Age <= 24 THEN 'Young Adult'
        WHEN Age <= 60 THEN 'Adult'
        ELSE 'Elder'
    END AS AgeGroup,
    CASE
        WHEN PolicyEndDate <= '2024-12-10' THEN 'Inactive'
        ELSE 'Active'
    END AS PolicyStatus,
    COUNT(*) AS PolicyCount,
    SUM(ClaimAmount) AS TotalClaims
FROM dbo.InsuranceData
GROUP BY
    CASE WHEN Age <= 24 THEN 'Young Adult' WHEN Age <= 60 THEN 'Adult' ELSE 'Elder' END,
    CASE WHEN PolicyEndDate <= '2024-12-10' THEN 'Inactive' ELSE 'Active' END;
