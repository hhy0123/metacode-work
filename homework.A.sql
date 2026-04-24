-- A. DDL
CREATE TABLE adlakehouse.events (
    eventid   BIGINT,
    eventtime TIMESTAMP,
    userid    STRING,
    amount    DOUBLE
)
PARTITIONED BY (day(eventtime))
LOCATION 's3://metacode-data-test/warehouse/adlakehouse/events'
TBLPROPERTIES (
    'table_type' = 'ICEBERG',
    'format'     = 'parquet'
);

-- A. INSERT 1
INSERT INTO adlakehouse.events VALUES
    (1, TIMESTAMP '2026-04-10 09:00:00', 'u1', 100.0),
    (2, TIMESTAMP '2026-04-10 10:00:00', 'u2', 200.0);

-- A. INSERT 2
INSERT INTO adlakehouse.events VALUES
    (3, TIMESTAMP '2026-04-11 11:00:00', 'u1', 150.0);

-- athena에서 실행한 코드 모음