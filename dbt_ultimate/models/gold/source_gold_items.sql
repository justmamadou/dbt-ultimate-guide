WITH deduplicated_items AS (
SELECT
    *,
    ROW_NUMBER() OVER (PARTITION BY id ORDER BY updateDate DESC) AS deduplication_id
FROM {{ source('source', 'items') }}
)
SELECT
    *
FROM deduplicated_items
WHERE deduplication_id = 1