-- Queries

-- Q 1: List all currently Active products, newest first, it makes a quick catalog check, shows that what can clients order right now?
SELECT product_id, name, family, year, status
FROM Product
WHERE status = 'Active'
ORDER BY year DESC;

-- Q 2: Show each Document alongside whichever Product or Platform owns. It shows that Document is linked to exactly one of the two, verify the Product and Platform belongs to "exclusive-or" ownership rule and give a human-readable owner name instead of two separate ID columns.
SELECT
    d.doc_code,
    d.document_name,
    COALESCE(pr.name, pl.name) AS owning_catalog_item,
    CASE WHEN d.product_id IS NOT NULL THEN 'Product' ELSE 'Platform' END AS owner_type
FROM Document d
LEFT JOIN Product  pr ON pr.product_id  = d.product_id
LEFT JOIN Platform pl ON pl.platform_id = d.platform_id
ORDER BY d.doc_code;

-- Q 3: Count how many Documents each Product currently has. It shows which products are well documented versus thinly covered.
SELECT p.product_id, p.name, COUNT(d.document_id) AS document_count
FROM Product p
JOIN Document d ON d.product_id = p.product_id
GROUP BY p.product_id, p.name
HAVING COUNT(d.document_id) >= 1
ORDER BY document_count DESC;

-- Q 4: Find Products that don't have a single Document written for them yet.It gives a documentation of coverage gap report for the content team.
SELECT p.product_id, p.name
FROM Product p
WHERE NOT EXISTS (
    SELECT 1 FROM Document d WHERE d.product_id = p.product_id
);

-- Q 5: For every Document, show its most recent Version, regardless of status, using a window function instead of a correlated subquery. It gives a single "what's the newest thing happening on this document" in dashboard view, so you can use the version_id to find the newest update.

SELECT document_id, version_id, version_no, status
FROM (
    SELECT v.*,
           ROW_NUMBER() OVER (PARTITION BY document_id ORDER BY version_no DESC) AS rn
    FROM Version v
) ranked
WHERE rn = 1;


-- Q 6: Which rows exist in V3-ENG-01 (final version) that did NOT exist in V0-ENG-01 (earliest version)? Shows the difference between two versions.
SELECT rc3.row_id, dr.row_type, rc3.content
FROM RowContent rc3
JOIN DocumentRow dr ON dr.row_id = rc3.row_id
WHERE rc3.version_id = 'V3-ENG-01'
  AND NOT EXISTS (
      SELECT 1 FROM RowContent rc0
      WHERE rc0.version_id = 'V0-ENG-01' AND rc0.row_id = rc3.row_id
  )
ORDER BY rc3.order_num;


-- Q 7: Render the H1/H2 outline of V3-ENG-01 with autocomputed section numbers like,1, 1.1, 2 .... It give the heading content of each document. In order to have a preview of what is inside this document.
WITH numbered AS (
    SELECT
        rc.order_num,
        dr.row_type,
        rc.content,
        SUM(CASE WHEN dr.row_type = 'H1' THEN 1 ELSE 0 END)
            OVER (ORDER BY rc.order_num) AS h1_num
    FROM RowContent rc
    JOIN DocumentRow dr ON dr.row_id = rc.row_id
    WHERE rc.version_id = 'V3-ENG-01'
)
SELECT
    order_num,
    row_type,
    content,
    CASE
        WHEN row_type = 'H1' THEN CAST(h1_num AS CHAR)
        WHEN row_type = 'H2' THEN CONCAT(h1_num, '.',
            SUM(CASE WHEN row_type = 'H2' THEN 1 ELSE 0 END)
                OVER (PARTITION BY h1_num ORDER BY order_num))
    END AS section_number
FROM numbered
WHERE row_type IN ('H1', 'H2')
ORDER BY order_num;


-- Q 8: For every Version, show total row count vs. how many of those rows are testable ACTION steps. It shows how many actions must actually be performed to run this test script once?

SELECT
    v.version_id,
    v.status,
    COUNT(*) AS total_rows,
    SUM(CASE WHEN dr.row_type = 'ACTION' THEN 1 ELSE 0 END) AS testable_action_rows
FROM Version v
JOIN RowContent rc ON rc.version_id = v.version_id
JOIN DocumentRow dr ON dr.row_id = rc.row_id
GROUP BY v.version_id, v.status
ORDER BY v.version_id;

-- Q 9: Which Documents are currently locked, by whom, and for how long has the lock been open? It helps an administrator spot drafts that have been checked for a suspiciously long time and may need to move the work forward or manual unlock.

SELECT
    d.doc_code,
    u.name AS locked_by,
    dl.locked_at,
    TIMESTAMPDIFF(DAY, dl.locked_at, NOW()) AS days_locked_so_far
FROM DocumentLock dl
JOIN Document d ON d.document_id = dl.document_id
JOIN Users u    ON u.user_id = dl.locked_by
WHERE dl.unlocked_at IS NULL
ORDER BY dl.locked_at;


-- Q 10: Which Users have made the most ChangeLog edits？It identifies the most active content authors for workload review.
SELECT u.name, COUNT(*) AS edit_count
FROM ChangeLog cl
JOIN Users u ON u.user_id = cl.changed_by
GROUP BY u.user_id, u.name
HAVING COUNT(*) >= 2
ORDER BY edit_count DESC;


-- Q 11: For each reviewer, compute their approval rate and rejection. It gives a reviewer-performance / strictness report for management.

SELECT
    u.name AS reviewer,
    COUNT(*) AS total_reviews,
    SUM(CASE WHEN at.outcome = 'Approved' THEN 1 ELSE 0 END) AS approved_count,
    SUM(CASE WHEN at.outcome = 'Rejected' THEN 1 ELSE 0 END) AS rejected_count,
    ROUND(100.0 * SUM(CASE WHEN at.outcome = 'Rejected' THEN 1 ELSE 0 END) / COUNT(*), 1) AS rejection_rate_pct
FROM ApprovalTask at
JOIN Users u ON u.user_id = at.reviewer_id
WHERE at.outcome IN ('Approved', 'Rejected')
GROUP BY u.user_id, u.name
ORDER BY rejection_rate_pct DESC;


-- Q 12: Full chronological ChangeLog audit trail for Document ENG-01. It gives the explicit workflow that who changed what, and when.

SELECT cl.changed_at, u.name AS changed_by, cl.change_type, cl.row_id, dr.row_type, cl.version_id
FROM ChangeLog cl
JOIN Users u        ON u.user_id = cl.changed_by
JOIN DocumentRow dr ON dr.row_id = cl.row_id
JOIN Version v       ON v.version_id = cl.version_id
JOIN Document d       ON d.document_id = v.document_id
WHERE d.doc_code = 'ENG-01'
ORDER BY cl.changed_at;


-- Q 13: Make sure that the author of the version of a document does not review his version, which means, the authors and reviewers are disjoint sets.

SELECT u.user_id, u.name
FROM Users u
WHERE u.user_id IN (SELECT created_by  FROM Version)
  AND u.user_id IN (SELECT reviewer_id FROM ApprovalTask);


-- Q 14: Which Users have unread notifications, and how many? It helps decide what to surface first when a user logs back in.

SELECT u.name, COUNT(*) AS unread_count
FROM Notification n
JOIN Users u ON u.user_id = n.user_id
WHERE n.is_read = FALSE
GROUP BY u.user_id, u.name
HAVING COUNT(*) >= 1
ORDER BY unread_count DESC;
 
 
-- Q 15: Which ProductOptionValue / PlatformOptionValue entries have never been selected by any Project? It creates catalog cleanup which flag configuration values nobody actually orders, which might be candidates for deprecation.

SELECT 'Product' AS option_scope, po.product_id AS owner_id, po.option_name, pov.option_value
FROM ProductOptionValue pov
JOIN ProductOption po ON po.option_id = pov.option_id
WHERE NOT EXISTS (
    SELECT 1 FROM ProjectProductOptionSelection ppos
    WHERE ppos.option_value_id = pov.option_value_id
)
UNION ALL
SELECT 'Platform' AS option_scope, plo.platform_id AS owner_id, plo.option_name, plov.option_value
FROM PlatformOptionValue plov
JOIN PlatformOption plo ON plo.option_id = plov.option_id
WHERE NOT EXISTS (
    SELECT 1 FROM ProjectPlatformOptionSelection ppls
    WHERE ppls.option_value_id = plov.option_value_id
)
ORDER BY option_scope, owner_id;
 

-- Q 16: For each Product Option, list its data type, Text-type options like Color show
-- NULL, since they have no predefined value list. It gives a compact, human-readable substitute for browsing Figure 2's table row by row.

SELECT
    po.product_id,
    po.option_name,
    po.data_type,
    GROUP_CONCAT(pov.option_value ORDER BY pov.option_value SEPARATOR ', ') AS valid_values
FROM ProductOption po
LEFT JOIN ProductOptionValue pov ON pov.option_id = po.option_id
GROUP BY po.option_id, po.product_id, po.option_name, po.data_type
ORDER BY po.product_id, po.option_name;



-- Q 17: For each Client, list which Documents (by doc_code) their Project(s) currently deploy. It gives a client-facing summary that what training material is this customer actually using right now?

SELECT
    p.client_name,
    p.project_id,
    GROUP_CONCAT(DISTINCT d.doc_code ORDER BY d.doc_code SEPARATOR ', ') AS deployed_documents
FROM Project p
JOIN ProjectDocumentVersion pdv ON pdv.project_id = p.project_id
JOIN Version v                  ON v.version_id = pdv.version_id
JOIN Document d                 ON d.document_id = v.document_id
GROUP BY p.client_name, p.project_id
ORDER BY p.client_name;
 
-- Q 18: For each Document a Project deploys, is the Project using the newly approved release, or an older one? It shows Projects that are running on a stale release and might need to be upgraded to the latest approved content.

SELECT d.doc_code, v.release_id, v.created_on, pdv.project_id
FROM ProjectDocumentVersion pdv
JOIN Version v   ON v.version_id = pdv.version_id
JOIN Document d  ON d.document_id = v.document_id
WHERE v.version_id = (
    SELECT v2.version_id
    FROM Version v2
    WHERE v2.document_id = v.document_id AND v2.status = 'Approved'
    ORDER BY v2.version_no DESC
    LIMIT 1
);


-- Q 19: Find RowContent and Project combinations where the Company test result disagrees with the Client test result for the exact same step, or has training gap on the client slide.
SELECT
    c.project_id,
    rc.content AS step_description,
    c.result  AS company_result,
    cl.result AS client_result
FROM TestResult c
JOIN TestResult cl
    ON cl.project_id       = c.project_id
   AND cl.row_content_id   = c.row_content_id
   AND cl.phase            = 'Client'
JOIN RowContent rc ON rc.row_content_id = c.row_content_id
WHERE c.phase = 'Company'
  AND c.result <> cl.result;
 


-- Q 20: Pass, Fail and N-A per Project, across all recorded tests. It gives a quality scorecard per project

SELECT
    p.project_id,
    p.project_name,
    SUM(CASE WHEN tr.result = 'Pass' THEN 1 ELSE 0 END) AS pass_count,
    SUM(CASE WHEN tr.result = 'Fail' THEN 1 ELSE 0 END) AS fail_count,
    SUM(CASE WHEN tr.result = 'N/A'  THEN 1 ELSE 0 END) AS na_count,
    COUNT(tr.test_result_id) AS total_tests
FROM Project p
LEFT JOIN TestResult tr ON tr.project_id = p.project_id
GROUP BY p.project_id, p.project_name
ORDER BY total_tests DESC;



