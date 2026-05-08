-- Lab 2.2 validation after DataSync copies raw files to processed/

SELECT *
FROM raw_data.test_customers
LIMIT 5;

-- Re-run the Lab 2.1 crawler after sync if you want the processed
-- objects cataloged as new tables.
