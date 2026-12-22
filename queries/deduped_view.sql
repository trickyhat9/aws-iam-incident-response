-- Portfolio copy: replace bucket and account placeholders before deployment.
CREATE VIEW irworkshopgluedatabase.deduplicated_cloudtrail AS
SELECT *
FROM
  (
   SELECT
     *
   , ROW_NUMBER() OVER (PARTITION BY eventid ORDER BY (CASE WHEN (evidence_source = 'native_cloudtrail') THEN 1 ELSE 2 END) ASC) dedup_rank
   FROM
     irworkshopgluedatabase.unified_cloudtrail
) 
WHERE ((dedup_rank = 1) OR (eventid IS NULL));
