CREATE TABLE json_cast_string (ts TIMESTAMP TIME INDEX, j JSON, b BINARY);

INSERT INTO json_cast_string VALUES
    (1, parse_json('[{"name":"probe"}]'), X'6869'),
    (2, parse_json('{"k":7}'), parse_json('{"k":7}')),
    (3, parse_json('[]'), NULL),
    (4, NULL, NULL);

-- Row 2 has identical bytes in both columns. Render the binary cast as hex
-- so its embedded control characters are visible in the result.
SELECT j::STRING AS json_text, j::STRING IS NULL AS is_null,
       arrow_typeof(j::STRING) AS result_type,
       encode(b::STRING, 'hex') AS binary_hex
FROM json_cast_string ORDER BY ts;

DROP TABLE json_cast_string;
