-- Task E(i): Extract one record per book from the OLTP database
-- Run this after selecting the final OLTP database.
USE ca22a0301;
SELECT
    b.BookID,
    b.Title,
    b.Author,
    b.Genre,
    mt.TierName AS MinimumMembershipTier,
    COALESCE(bc.TotalCopies, 0) AS TotalCopies,
    COALESCE(bc.LostCopies, 0) AS LostCopies,
    COALESCE(l.TotalLoans, 0) AS TotalLoans
FROM Book AS b
INNER JOIN MembershipTier AS mt
    ON b.MinTierID = mt.TierID
LEFT JOIN (
    SELECT
        BookID,
        COUNT(*) AS TotalCopies,
        SUM(CASE WHEN Status = 'Lost' THEN 1 ELSE 0 END) AS LostCopies
    FROM BookCopy
    GROUP BY BookID
) AS bc
    ON b.BookID = bc.BookID
LEFT JOIN (
    SELECT
        BookID,
        COUNT(*) AS TotalLoans
    FROM Loan
    GROUP BY BookID
) AS l
    ON b.BookID = l.BookID
ORDER BY b.BookID;
