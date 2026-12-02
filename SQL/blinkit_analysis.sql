Microsoft Windows [Version 10.0.26100.5074]
(c) Microsoft Corporation. All rights reserved.

C:\Users\sowmy>"c:\program files\mysql\mysql server 8.0\bin\mysql.exe" -u root -p
Enter password: *********
Welcome to the MySQL monitor.  Commands end with ; or \g.
Your MySQL connection id is 8
Server version: 8.0.45 MySQL Community Server - GPL

Copyright (c) 2000, 2026, Oracle and/or its affiliates.

Oracle is a registered trademark of Oracle Corporation and/or its
affiliates. Other names may be trademarks of their respective
owners.

Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.

mysql> create database blinkit_analysis;
Query OK, 1 row affected (0.12 sec)

mysql> use blinkit_analysis;
Database changed
mysql> create table blinkit_sales(item_fat_content VARCHAR(20),
    -> item_identifier VARCHAR(20),item_type VARCHAR(20),outlet_establishment_year INT,outlet_identifier VARCHAR(20),outlet_location_type VARCHAR(20),
    -> outlet_size VARCHAR(20),outlet_type VARCHAR(20),item_visibility DECIMAL(10,6),sales DECIMAL(10,2),rating DECIMAL(5,2));
Query OK, 0 rows affected (0.12 sec)

mysql> describe blinkit_sales;
+---------------------------+---------------+------+-----+---------+-------+
| Field                     | Type          | Null | Key | Default | Extra |
+---------------------------+---------------+------+-----+---------+-------+
| item_fat_content          | varchar(20)   | YES  |     | NULL    |       |
| item_identifier           | varchar(20)   | YES  |     | NULL    |       |
| item_type                 | varchar(20)   | YES  |     | NULL    |       |
| outlet_establishment_year | int           | YES  |     | NULL    |       |
| outlet_identifier         | varchar(20)   | YES  |     | NULL    |       |
| outlet_location_type      | varchar(20)   | YES  |     | NULL    |       |
| outlet_size               | varchar(20)   | YES  |     | NULL    |       |
| outlet_type               | varchar(20)   | YES  |     | NULL    |       |
| item_visibility           | decimal(10,6) | YES  |     | NULL    |       |
| sales                     | decimal(10,2) | YES  |     | NULL    |       |
| rating                    | decimal(5,2)  | YES  |     | NULL    |       |
+---------------------------+---------------+------+-----+---------+-------+
11 rows in set (0.08 sec)

mysql> alter table blinkit_sales
    -> add column item_weight DECIMAL(10,2)
    -> after item_visibility;
Query OK, 0 rows affected (0.13 sec)
Records: 0  Duplicates: 0  Warnings: 0

mysql> describe blinkit_sales;
+---------------------------+---------------+------+-----+---------+-------+
| Field                     | Type          | Null | Key | Default | Extra |
+---------------------------+---------------+------+-----+---------+-------+
| item_fat_content          | varchar(20)   | YES  |     | NULL    |       |
| item_identifier           | varchar(20)   | YES  |     | NULL    |       |
| item_type                 | varchar(20)   | YES  |     | NULL    |       |
| outlet_establishment_year | int           | YES  |     | NULL    |       |
| outlet_identifier         | varchar(20)   | YES  |     | NULL    |       |
| outlet_location_type      | varchar(20)   | YES  |     | NULL    |       |
| outlet_size               | varchar(20)   | YES  |     | NULL    |       |
| outlet_type               | varchar(20)   | YES  |     | NULL    |       |
| item_visibility           | decimal(10,6) | YES  |     | NULL    |       |
| item_weight               | decimal(10,2) | YES  |     | NULL    |       |
| sales                     | decimal(10,2) | YES  |     | NULL    |       |
| rating                    | decimal(5,2)  | YES  |     | NULL    |       |
+---------------------------+---------------+------+-----+---------+-------+
12 rows in set (0.00 sec)

mysql> SHOW VARIABLES LIKE 'local_infile';
+---------------+-------+
| Variable_name | Value |
+---------------+-------+
| local_infile  | OFF   |
+---------------+-------+
1 row in set (0.05 sec)

mysql> set global local_infile=1;
Query OK, 0 rows affected (0.02 sec)

mysql> exit;
Bye

C:\Users\sowmy>"c:\program files\mysql\mysql server 8.0\bin\mysql.exe" -u root -p
Enter password: *********
Welcome to the MySQL monitor.  Commands end with ; or \g.
Your MySQL connection id is 9
Server version: 8.0.45 MySQL Community Server - GPL

Copyright (c) 2000, 2026, Oracle and/or its affiliates.

Oracle is a registered trademark of Oracle Corporation and/or its
affiliates. Other names may be trademarks of their respective
owners.

Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.

mysql> use blinkit_analysis;
Database changed
mysql> show variables like 'local_infile';
+---------------+-------+
| Variable_name | Value |
+---------------+-------+
| local_infile  | ON    |
+---------------+-------+
1 row in set (0.01 sec)

mysql> LOAD DATA LOCAL INFILE 'C:/Users/sowmy/Downloads/Blinkit_Cleaned_Data.csv'
    -> INTO TABLE blinkit_sales
    -> FIELDS TERMINATED BY ','
    -> ENCLOSED BY '"'
    -> LINES TERMINATED BY '\n'
    -> IGNORE 1 ROWS
    -> (
    ->     item_fat_content,
    ->     item_identifier,
    ->     item_type,
    ->     outlet_establishment_year,
    ->     outlet_identifier,
    ->     outlet_location_type,
    ->     outlet_size,
    ->     outlet_type,
    ->     item_visibility,
    ->     item_weight,
    ->     sales,
    ->     rating
    -> );
ERROR 2068 (HY000): LOAD DATA LOCAL INFILE file request rejected due to restrictions on access.
mysql> "c:\program files\mysql\mysql server 8.0\bin\mysql.exe" --local-infile=1 -u root -p
    -> exir;
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near '"c:\program files\mysql\mysql server 8.0\bin\mysql.exe" --local-infile=1 -u root' at line 1
mysql> exit;
Bye

C:\Users\sowmy>"c:\program files\mysql\mysql server 8.0\bin\mysql.exe" --local-infile=1 -u root -p
Enter password: *********
Welcome to the MySQL monitor.  Commands end with ; or \g.
Your MySQL connection id is 10
Server version: 8.0.45 MySQL Community Server - GPL

Copyright (c) 2000, 2026, Oracle and/or its affiliates.

Oracle is a registered trademark of Oracle Corporation and/or its
affiliates. Other names may be trademarks of their respective
owners.

Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.

mysql> SHOW VARIABLES LIKE 'local_infile';
+---------------+-------+
| Variable_name | Value |
+---------------+-------+
| local_infile  | ON    |
+---------------+-------+
1 row in set (0.00 sec)

mysql> USE blinkit_analysis;
Database changed
mysql> LOAD DATA LOCAL INFILE 'C:/Users/sowmy/Downloads/Blinkit_Cleaned_Data.csv'
    -> INTO TABLE blinkit_sales
    -> FIELDS TERMINATED BY ','
    -> ENCLOSED BY '"'
    -> LINES TERMINATED BY '\n'
    -> IGNORE 1 ROWS
    -> (
    ->     item_fat_content,
    ->     item_identifier,
    ->     item_type,
    ->     outlet_establishment_year,
    ->     outlet_identifier,
    ->     outlet_location_type,
    ->     outlet_size,
    ->     outlet_type,
    ->     item_visibility,
    ->     item_weight,
    ->     sales,
    ->     rating
    -> );
Query OK, 8523 rows affected, 18816 warnings (0.31 sec)
Records: 8523  Deleted: 0  Skipped: 0  Warnings: 18816

mysql> SHOW WARNINGS LIMIT 10;
+---------+------+------------------------------------------------------+
| Level   | Code | Message                                              |
+---------+------+------------------------------------------------------+
| Warning | 1265 | Data truncated for column 'item_type' at row 1       |
| Note    | 1265 | Data truncated for column 'item_visibility' at row 1 |
| Note    | 1265 | Data truncated for column 'sales' at row 1           |
| Note    | 1265 | Data truncated for column 'item_visibility' at row 2 |
| Note    | 1265 | Data truncated for column 'sales' at row 2           |
| Note    | 1265 | Data truncated for column 'item_visibility' at row 3 |
| Note    | 1265 | Data truncated for column 'sales' at row 3           |
| Note    | 1265 | Data truncated for column 'item_visibility' at row 4 |
| Note    | 1265 | Data truncated for column 'sales' at row 4           |
| Note    | 1265 | Data truncated for column 'item_visibility' at row 5 |
+---------+------+------------------------------------------------------+
10 rows in set (0.00 sec)

mysql> describe blinkit_sales;
+---------------------------+---------------+------+-----+---------+-------+
| Field                     | Type          | Null | Key | Default | Extra |
+---------------------------+---------------+------+-----+---------+-------+
| item_fat_content          | varchar(20)   | YES  |     | NULL    |       |
| item_identifier           | varchar(20)   | YES  |     | NULL    |       |
| item_type                 | varchar(20)   | YES  |     | NULL    |       |
| outlet_establishment_year | int           | YES  |     | NULL    |       |
| outlet_identifier         | varchar(20)   | YES  |     | NULL    |       |
| outlet_location_type      | varchar(20)   | YES  |     | NULL    |       |
| outlet_size               | varchar(20)   | YES  |     | NULL    |       |
| outlet_type               | varchar(20)   | YES  |     | NULL    |       |
| item_visibility           | decimal(10,6) | YES  |     | NULL    |       |
| item_weight               | decimal(10,2) | YES  |     | NULL    |       |
| sales                     | decimal(10,2) | YES  |     | NULL    |       |
| rating                    | decimal(5,2)  | YES  |     | NULL    |       |
+---------------------------+---------------+------+-----+---------+-------+
12 rows in set (0.01 sec)

mysql> select * from blinkit_sales limit 5;
+------------------+-----------------+----------------------+---------------------------+-------------------+----------------------+-------------+-------------------+-----------------+-------------+--------+--------+
| item_fat_content | item_identifier | item_type            | outlet_establishment_year | outlet_identifier | outlet_location_type | outlet_size | outlet_type       | item_visibility | item_weight | sales  | rating |
+------------------+-----------------+----------------------+---------------------------+-------------------+----------------------+-------------+-------------------+-----------------+-------------+--------+--------+
| Regular          | FDX32           | Fruits and Vegetable |                      2012 | OUT049            | Tier 1               | Medium      | Supermarket Type1 |        0.100014 |       15.10 | 145.48 |   5.00 |
| Low Fat          | NCB42           | Health and Hygiene   |                      2022 | OUT018            | Tier 3               | Medium      | Supermarket Type2 |        0.008596 |       11.80 | 115.35 |   5.00 |
| Regular          | FDR28           | Frozen Foods         |                      2016 | OUT046            | Tier 1               | Small       | Supermarket Type1 |        0.025896 |       13.85 | 165.02 |   5.00 |
| Regular          | FDL50           | Canned               |                      2014 | OUT013            | Tier 3               | High        | Supermarket Type1 |        0.042278 |       12.15 | 126.50 |   5.00 |
| Low Fat          | DRI25           | Soft Drinks          |                      2015 | OUT045            | Tier 2               | Small       | Supermarket Type1 |        0.033970 |       19.60 |  55.16 |   5.00 |
+------------------+-----------------+----------------------+---------------------------+-------------------+----------------------+-------------+-------------------+-----------------+-------------+--------+--------+
5 rows in set (0.00 sec)

mysql> alter table blinkit_sales
    -> modify item_visibility decimal(18,10);
Query OK, 8523 rows affected (0.26 sec)
Records: 8523  Duplicates: 0  Warnings: 0

mysql> alter table blinkit_sales
    -> modify item_type varchar(50);
Query OK, 0 rows affected (0.02 sec)
Records: 0  Duplicates: 0  Warnings: 0

mysql> alter table blinkit_sales
    -> modify sales decimal(18,6);
Query OK, 8523 rows affected (0.26 sec)
Records: 8523  Duplicates: 0  Warnings: 0

mysql> truncate table blinkit_sales;
Query OK, 0 rows affected (0.12 sec)

mysql> LOAD DATA LOCAL INFILE 'C:/Users/sowmy/Downloads/Blinkit_Cleaned_Data.csv'
    -> INTO TABLE blinkit_sales
    -> FIELDS TERMINATED BY ','
    -> ENCLOSED BY '"'
    -> LINES TERMINATED BY '\n'
    -> IGNORE 1 ROWS
    -> (
    ->     item_fat_content,
    ->     item_identifier,
    ->     item_type,
    ->     outlet_establishment_year,
    ->     outlet_identifier,
    ->     outlet_location_type,
    ->     outlet_size,
    ->     outlet_type,
    ->     item_visibility,
    ->     item_weight,
    ->     sales,
    ->     rating
    -> );
Query OK, 8523 rows affected, 1147 warnings (0.24 sec)
Records: 8523  Deleted: 0  Skipped: 0  Warnings: 1147

mysql> SHOW WARNINGS LIMIT 15;
+-------+------+----------------------------------------------------+
| Level | Code | Message                                            |
+-------+------+----------------------------------------------------+
| Note  | 1265 | Data truncated for column 'item_weight' at row 27  |
| Note  | 1265 | Data truncated for column 'item_weight' at row 50  |
| Note  | 1265 | Data truncated for column 'item_weight' at row 66  |
| Note  | 1265 | Data truncated for column 'item_weight' at row 72  |
| Note  | 1265 | Data truncated for column 'item_weight' at row 84  |
| Note  | 1265 | Data truncated for column 'item_weight' at row 87  |
| Note  | 1265 | Data truncated for column 'item_weight' at row 89  |
| Note  | 1265 | Data truncated for column 'item_weight' at row 116 |
| Note  | 1265 | Data truncated for column 'item_weight' at row 138 |
| Note  | 1265 | Data truncated for column 'item_weight' at row 143 |
| Note  | 1265 | Data truncated for column 'item_weight' at row 146 |
| Note  | 1265 | Data truncated for column 'item_weight' at row 150 |
| Note  | 1265 | Data truncated for column 'item_weight' at row 160 |
| Note  | 1265 | Data truncated for column 'item_weight' at row 173 |
| Note  | 1265 | Data truncated for column 'item_weight' at row 184 |
+-------+------+----------------------------------------------------+
15 rows in set (0.00 sec)

mysql> select count(*) as total_records,count(item_weight) as non_null_weights,min(item_weight) as minimum_weight,max(item_weight) as maximum_weight
    -> from blinkit_sales;
+---------------+------------------+----------------+----------------+
| total_records | non_null_weights | minimum_weight | maximum_weight |
+---------------+------------------+----------------+----------------+
|          8523 |             8523 |           4.56 |          21.35 |
+---------------+------------------+----------------+----------------+
1 row in set (0.04 sec)

mysql> select item_identifier,item_weight
    -> from blinkit_sales
    -> where item_weight is null
    -> limit 10;
Empty set (0.01 sec)

mysql> select item_identifier,item_weight
    -> from blinkit_sales
    -> limit 15;
+-----------------+-------------+
| item_identifier | item_weight |
+-----------------+-------------+
| FDX32           |       15.10 |
| NCB42           |       11.80 |
| FDR28           |       13.85 |
| FDL50           |       12.15 |
| DRI25           |       19.60 |
| FDS52           |        8.89 |
| NCU05           |       11.80 |
| NCD30           |       19.70 |
| FDW20           |       20.75 |
| FDX25           |       12.60 |
| FDX21           |       12.60 |
| NCU41           |       18.85 |
| FDL20           |       17.10 |
| NCR54           |       16.35 |
| FDH19           |       12.60 |
+-----------------+-------------+
15 rows in set (0.00 sec)

mysql> show create table blinkit_sales;
+---------------+-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| Table         | Create Table                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          |
+---------------+-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| blinkit_sales | CREATE TABLE `blinkit_sales` (
  `item_fat_content` varchar(20) DEFAULT NULL,
  `item_identifier` varchar(20) DEFAULT NULL,
  `item_type` varchar(50) DEFAULT NULL,
  `outlet_establishment_year` int DEFAULT NULL,
  `outlet_identifier` varchar(20) DEFAULT NULL,
  `outlet_location_type` varchar(20) DEFAULT NULL,
  `outlet_size` varchar(20) DEFAULT NULL,
  `outlet_type` varchar(20) DEFAULT NULL,
  `item_visibility` decimal(18,10) DEFAULT NULL,
  `item_weight` decimal(10,2) DEFAULT NULL,
  `sales` decimal(18,6) DEFAULT NULL,
  `rating` decimal(5,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci |
+---------------+-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
1 row in set (0.02 sec)

mysql> ALTER TABLE blinkit_sales
    -> MODIFY item_weight DECIMAL(18,6);
Query OK, 8523 rows affected (0.30 sec)
Records: 8523  Duplicates: 0  Warnings: 0

mysql> TRUNCATE TABLE blinkit_sales;
Query OK, 0 rows affected (0.07 sec)

mysql> SHOW WARNINGS LIMIT 10;
Empty set (0.00 sec)

mysql> select count(*) as total_records
    -> from blinkit_sales;
+---------------+
| total_records |
+---------------+
|             0 |
+---------------+
1 row in set (0.00 sec)

mysql> select * from blinkit_sales limit 5;
Empty set (0.00 sec)

mysql> select count(*) as total_record from blinkit_sales;
+--------------+
| total_record |
+--------------+
|            0 |
+--------------+
1 row in set (0.00 sec)

mysql> SELECT DATABASE();
+------------------+
| DATABASE()       |
+------------------+
| blinkit_analysis |
+------------------+
1 row in set (0.00 sec)

mysql> SHOW TABLES;
+----------------------------+
| Tables_in_blinkit_analysis |
+----------------------------+
| blinkit_sales              |
+----------------------------+
1 row in set (0.02 sec)

mysql> SELECT COUNT(*) AS total_records
    -> FROM blinkit_analysis.blinkit_sales;
+---------------+
| total_records |
+---------------+
|             0 |
+---------------+
1 row in set (0.00 sec)

mysql> USE blinkit_analysis;
Database changed
mysql> LOAD DATA LOCAL INFILE 'C:/Users/sowmy/Downloads/Blinkit_Cleaned_Data.csv'
    -> INTO TABLE blinkit_analysis.blinkit_sales
    -> FIELDS TERMINATED BY ','
    -> ENCLOSED BY '"'
    -> LINES TERMINATED BY '\n'
    -> IGNORE 1 ROWS
    -> (
    ->     item_fat_content,
    ->     item_identifier,
    ->     item_type,
    ->     outlet_establishment_year,
    ->     outlet_identifier,
    ->     outlet_location_type,
    ->     outlet_size,
    ->     outlet_type,
    ->     item_visibility,
    ->     item_weight,
    ->     sales,
    ->     rating
    -> );
Query OK, 8523 rows affected (0.27 sec)
Records: 8523  Deleted: 0  Skipped: 0  Warnings: 0

mysql> select count(*) as total_records
    -> from blinkit_analysis.blinkit_sales;
+---------------+
| total_records |
+---------------+
|          8523 |
+---------------+
1 row in set (0.01 sec)

mysql> select sum(item_identifier is null) as missing_item_id,
    -> sum(item_type is null) as missing_item_type,
    -> sum(item_weight is null) as missing_item_weight,
    -> sum(sales is null) as missing_sales,
    -> sum(rating is null) as missing_rating
    -> from blinkit_sales;
+-----------------+-------------------+---------------------+---------------+----------------+
| missing_item_id | missing_item_type | missing_item_weight | missing_sales | missing_rating |
+-----------------+-------------------+---------------------+---------------+----------------+
|               0 |                 0 |                   0 |             0 |              0 |
+-----------------+-------------------+---------------------+---------------+----------------+
1 row in set (0.02 sec)

mysql> select round(sum(sales),2) as total_sales
    -> from blinkit_analysis;
ERROR 1146 (42S02): Table 'blinkit_analysis.blinkit_analysis' doesn't exist
mysql> select round(sum(sales),2) as total_sales
    -> from blinkit_sales;
+-------------+
| total_sales |
+-------------+
|  1201681.49 |
+-------------+
1 row in set (0.01 sec)

mysql> select count(*) as taotal_records,
    -> round(sum(sales),2) as total_sales,
    -> round(avg(sales),2) as average_sales,
    -> round(min(sales),2) as minimum_sales,
    -> round(max(sales),2) as maximum_sales
    -> from blinkit_sales;
+----------------+-------------+---------------+---------------+---------------+
| taotal_records | total_sales | average_sales | minimum_sales | maximum_sales |
+----------------+-------------+---------------+---------------+---------------+
|           8523 |  1201681.49 |        140.99 |         31.29 |        266.89 |
+----------------+-------------+---------------+---------------+---------------+
1 row in set (0.02 sec)

mysql> SELECT
    ->     COUNT(*) AS total_records,
    ->     ROUND(SUM(sales), 2) AS total_sales,
    ->     ROUND(AVG(sales), 2) AS average_sales,
    ->     ROUND(MIN(sales), 2) AS minimum_sales,
    ->     ROUND(MAX(sales), 2) AS maximum_sales
    -> FROM blinkit_sales;
+---------------+-------------+---------------+---------------+---------------+
| total_records | total_sales | average_sales | minimum_sales | maximum_sales |
+---------------+-------------+---------------+---------------+---------------+
|          8523 |  1201681.49 |        140.99 |         31.29 |        266.89 |
+---------------+-------------+---------------+---------------+---------------+
1 row in set (0.02 sec)

mysql> select item_type,round(avg(sales),2) as average_sales,
    -> round(sum(sales),2) as total_sales
    -> from blinkit_sales
    -> group by item_type
    -> order by average_sales desc;
+-----------------------+---------------+-------------+
| item_type             | average_sales | total_sales |
+-----------------------+---------------+-------------+
| Household             |        149.42 |   135976.53 |
| Dairy                 |        148.50 |   101276.46 |
| Starchy Foods         |        147.84 |    21880.03 |
| Snack Foods           |        146.19 |   175433.92 |
| Fruits and Vegetables |        144.58 |   178124.08 |
| Seafood               |        141.84 |     9077.87 |
| Breakfast             |        141.79 |    15596.70 |
| Breads                |        140.95 |    35379.12 |
| Meat                  |        139.88 |    59449.86 |
| Canned                |        139.76 |    90706.73 |
| Frozen Foods          |        138.50 |   118558.88 |
| Hard Drinks           |        137.08 |    29334.68 |
| Others                |        132.85 |    22451.89 |
| Soft Drinks           |        131.49 |    58514.17 |
| Health and Hygiene    |        130.82 |    68025.84 |
| Baking Goods          |        126.38 |    81894.74 |
+-----------------------+---------------+-------------+
16 rows in set (0.04 sec)

mysql> select outlet_type,count(*) as total_records,
    -> round(sum(sales),2) as total_sales,
    -> round(avg(sales),2) as average_sales
    -> from blinkit_sales
    -> group by outlet_type
    -> order by total_sales desc;
+-------------------+---------------+-------------+---------------+
| outlet_type       | total_records | total_sales | average_sales |
+-------------------+---------------+-------------+---------------+
| Supermarket Type1 |          5577 |   787549.89 |        141.21 |
| Grocery Store     |          1083 |   151939.15 |        140.29 |
| Supermarket Type2 |           928 |   131477.78 |        141.68 |
| Supermarket Type3 |           935 |   130714.67 |        139.80 |
+-------------------+---------------+-------------+---------------+
4 rows in set (0.04 sec)

mysql> SELECT
    ->     outlet_type,
    ->     ROUND(SUM(sales), 2) AS total_sales,
    ->     ROUND(
    ->         SUM(sales) * 100 /
    ->         (SELECT SUM(sales) FROM blinkit_sales),
    ->         2
    ->     ) AS sales_percentage
    -> FROM blinkit_sales
    -> GROUP BY outlet_type
    -> ORDER BY sales_percentage DESC;
+-------------------+-------------+------------------+
| outlet_type       | total_sales | sales_percentage |
+-------------------+-------------+------------------+
| Supermarket Type1 |   787549.89 |            65.54 |
| Grocery Store     |   151939.15 |            12.64 |
| Supermarket Type2 |   131477.78 |            10.94 |
| Supermarket Type3 |   130714.67 |            10.88 |
+-------------------+-------------+------------------+
4 rows in set (0.06 sec)

mysql> SELECT
    ->     outlet_location_type,
    ->     COUNT(*) AS total_records,
    ->     ROUND(SUM(sales), 2) AS total_sales,
    ->     ROUND(AVG(sales), 2) AS average_sales
    -> FROM blinkit_sales
    -> GROUP BY outlet_location_type
    -> ORDER BY total_sales DESC;
+----------------------+---------------+-------------+---------------+
| outlet_location_type | total_records | total_sales | average_sales |
+----------------------+---------------+-------------+---------------+
| Tier 3               |          3350 |   472133.03 |        140.94 |
| Tier 2               |          2785 |   393150.65 |        141.17 |
| Tier 1               |          2388 |   336397.81 |        140.87 |
+----------------------+---------------+-------------+---------------+
3 rows in set (0.04 sec)

mysql> select item_fat_content,
    -> count(*) as total_records,
    -> round(sum(sales),2) as total_sales,
    -> round(avg(sales),2) as average_sales
    -> from blinkit_sales
    -> group by item_fat_content
    -> order by total_sales desc;
+------------------+---------------+-------------+---------------+
| item_fat_content | total_records | total_sales | average_sales |
+------------------+---------------+-------------+---------------+
| Low Fat          |          5517 |   776319.69 |        140.71 |
| Regular          |          3006 |   425361.80 |        141.50 |
+------------------+---------------+-------------+---------------+
2 rows in set (0.03 sec)

mysql> select item_identifier,item_type,item_fat_content,round(sales,2) as sales
    -> from blinkit_sales
    -> order by sales desc
    -> limit 10;
+-----------------+--------------------+------------------+--------+
| item_identifier | item_type          | item_fat_content | sales  |
+-----------------+--------------------+------------------+--------+
| FDS13           | Canned             | Low Fat          | 266.89 |
| FDR25           | Canned             | Regular          | 266.89 |
| FDK51           | Dairy              | Low Fat          | 266.69 |
| NCS29           | Health and Hygiene | Low Fat          | 266.69 |
| FDS13           | Canned             | Low Fat          | 266.59 |
| NCS29           | Health and Hygiene | Low Fat          | 266.59 |
| NCS29           | Health and Hygiene | Low Fat          | 266.29 |
| FDS13           | Canned             | Low Fat          | 266.19 |
| FDK51           | Dairy              | Low Fat          | 266.19 |
| NCM05           | Health and Hygiene | Low Fat          | 266.02 |
+-----------------+--------------------+------------------+--------+
10 rows in set (0.02 sec)

mysql> SELECT
    ->     item_identifier,
    ->     item_type,
    ->     item_fat_content,
    ->     ROUND(sales, 2) AS sales
    -> FROM blinkit_sales
    -> ORDER BY sales ASC
    -> LIMIT 10;
+-----------------+--------------+------------------+-------+
| item_identifier | item_type    | item_fat_content | sales |
+-----------------+--------------+------------------+-------+
| DRK12           | Soft Drinks  | Low Fat          | 31.29 |
| DRK12           | Soft Drinks  | Low Fat          | 31.49 |
| DRK12           | Soft Drinks  | Low Fat          | 31.89 |
| FDX59           | Breads       | Low Fat          | 31.96 |
| FDG40           | Frozen Foods | Low Fat          | 31.96 |
| FDV28           | Frozen Foods | Regular          | 32.06 |
| DRK12           | Soft Drinks  | Low Fat          | 32.09 |
| FDU21           | Snack Foods  | Regular          | 32.36 |
| NCO06           | Household    | Low Fat          | 32.46 |
| DRK12           | Soft Drinks  | Low Fat          | 32.49 |
+-----------------+--------------+------------------+-------+
10 rows in set (0.02 sec)

mysql> SELECT
    ->     outlet_establishment_year,
    ->     COUNT(*) AS total_records,
    ->     ROUND(SUM(sales), 2) AS total_sales,
    ->     ROUND(AVG(sales), 2) AS average_sales
    -> FROM blinkit_sales
    -> GROUP BY outlet_establishment_year
    -> ORDER BY outlet_establishment_year;
+---------------------------+---------------+-------------+---------------+
| outlet_establishment_year | total_records | total_sales | average_sales |
+---------------------------+---------------+-------------+---------------+
|                      2011 |           555 |    78131.57 |        140.78 |
|                      2012 |           930 |   130476.86 |        140.30 |
|                      2014 |           932 |   131809.02 |        141.43 |
|                      2015 |           929 |   130942.78 |        140.95 |
|                      2016 |           930 |   132113.37 |        142.06 |
|                      2017 |           930 |   133103.91 |        143.12 |
|                      2018 |          1463 |   204522.26 |        139.80 |
|                      2020 |           926 |   129103.96 |        139.42 |
|                      2022 |           928 |   131477.78 |        141.68 |
+---------------------------+---------------+-------------+---------------+
9 rows in set (0.03 sec)

mysql> SELECT
    ->     outlet_size,
    ->     COUNT(*) AS total_records,
    ->     ROUND(SUM(sales), 2) AS total_sales,
    ->     ROUND(AVG(sales), 2) AS average_sales
    -> FROM blinkit_sales
    -> GROUP BY outlet_size
    -> ORDER BY total_sales DESC;
+-------------+---------------+-------------+---------------+
| outlet_size | total_records | total_sales | average_sales |
+-------------+---------------+-------------+---------------+
| Medium      |          3631 |   507895.74 |        139.88 |
| Small       |          3139 |   444794.17 |        141.70 |
| High        |          1753 |   248991.59 |        142.04 |
+-------------+---------------+-------------+---------------+
3 rows in set (0.03 sec)

mysql> SELECT
    ->     outlet_type,
    ->     COUNT(*) AS total_records,
    ->     ROUND(AVG(rating), 2) AS average_rating,
    ->     ROUND(AVG(sales), 2) AS average_sales
    -> FROM blinkit_sales
    -> GROUP BY outlet_type
    -> ORDER BY average_rating DESC;
+-------------------+---------------+----------------+---------------+
| outlet_type       | total_records | average_rating | average_sales |
+-------------------+---------------+----------------+---------------+
| Grocery Store     |          1083 |           3.99 |        140.29 |
| Supermarket Type2 |           928 |           3.97 |        141.68 |
| Supermarket Type1 |          5577 |           3.96 |        141.21 |
| Supermarket Type3 |           935 |           3.95 |        139.80 |
+-------------------+---------------+----------------+---------------+
4 rows in set (0.03 sec)

mysql> SELECT
    ->     item_type,
    ->     COUNT(*) AS total_records,
    ->     ROUND(SUM(sales), 2) AS total_sales,
    ->     ROUND(AVG(sales), 2) AS average_sales
    -> FROM blinkit_sales
    -> GROUP BY item_type
    -> ORDER BY total_sales DESC
    -> LIMIT 5;
+-----------------------+---------------+-------------+---------------+
| item_type             | total_records | total_sales | average_sales |
+-----------------------+---------------+-------------+---------------+
| Fruits and Vegetables |          1232 |   178124.08 |        144.58 |
| Snack Foods           |          1200 |   175433.92 |        146.19 |
| Household             |           910 |   135976.53 |        149.42 |
| Frozen Foods          |           856 |   118558.88 |        138.50 |
| Dairy                 |           682 |   101276.46 |        148.50 |
+-----------------------+---------------+-------------+---------------+
5 rows in set (0.02 sec)

mysql> SELECT
    ->     CASE
    ->         WHEN item_visibility = 0 THEN 'Zero Visibility'
    ->         WHEN item_visibility <= 0.10 THEN 'Low Visibility'
    ->         WHEN item_visibility <= 0.20 THEN 'Medium Visibility'
    ->         ELSE 'High Visibility'
    ->     END AS visibility_group,
    ->     COUNT(*) AS total_records,
    ->     ROUND(AVG(item_visibility), 4) AS average_visibility,
    ->     ROUND(AVG(sales), 2) AS average_sales,
    ->     ROUND(SUM(sales), 2) AS total_sales
    -> FROM blinkit_sales
    -> GROUP BY visibility_group
    -> ORDER BY average_visibility;
+-------------------+---------------+--------------------+---------------+-------------+
| visibility_group  | total_records | average_visibility | average_sales | total_sales |
+-------------------+---------------+--------------------+---------------+-------------+
| Zero Visibility   |           526 |             0.0000 |        138.12 |    72649.62 |
| Low Visibility    |          6067 |             0.0473 |        142.09 |   862055.89 |
| Medium Visibility |          1796 |             0.1356 |        138.11 |   248053.81 |
| High Visibility   |           134 |             0.2483 |        141.21 |    18922.16 |
+-------------------+---------------+--------------------+---------------+-------------+
4 rows in set (0.03 sec)

mysql> SELECT
    ->     CASE
    ->         WHEN sales >= 200 THEN 'High Sales'
    ->         WHEN sales >= 100 THEN 'Medium Sales'
    ->         ELSE 'Low Sales'
    ->     END AS sales_category,
    ->     COUNT(*) AS total_records,
    ->     ROUND(SUM(sales), 2) AS total_sales,
    ->     ROUND(AVG(sales), 2) AS average_sales
    -> FROM blinkit_sales
    -> GROUP BY sales_category
    -> ORDER BY average_sales DESC;
+----------------+---------------+-------------+---------------+
| sales_category | total_records | total_sales | average_sales |
+----------------+---------------+-------------+---------------+
| High Sales     |          1440 |   341646.58 |        237.25 |
| Medium Sales   |          4644 |   698211.97 |        150.35 |
| Low Sales      |          2439 |   161822.95 |         66.35 |
+----------------+---------------+-------------+---------------+
3 rows in set (0.03 sec)

mysql> SELECT
    ->     outlet_type,
    ->     ROUND(SUM(sales), 2) AS total_sales,
    ->     RANK() OVER (
    ->         ORDER BY SUM(sales) DESC
    ->     ) AS sales_rank
    -> FROM blinkit_sales
    -> GROUP BY outlet_type;
+-------------------+-------------+------------+
| outlet_type       | total_sales | sales_rank |
+-------------------+-------------+------------+
| Supermarket Type1 |   787549.89 |          1 |
| Grocery Store     |   151939.15 |          2 |
| Supermarket Type2 |   131477.78 |          3 |
| Supermarket Type3 |   130714.67 |          4 |
+-------------------+-------------+------------+
4 rows in set (0.05 sec)

mysql> select count(*) as total_records
    -> from blinkit_sales;
+---------------+
| total_records |
+---------------+
|          8523 |
+---------------+
1 row in set (0.01 sec)

mysql> select round(sum(sales),2) as total_sales
    -> from blinkit_sales;
+-------------+
| total_sales |
+-------------+
|  1201681.49 |
+-------------+
1 row in set (0.01 sec)

mysql> tee C:/Users/sowmy/Downloads/blinkit_analysis.txt;
Logging to file 'C:/Users/sowmy/Downloads/blinkit_analysis.txt'
mysql> USE blinkit_analysis;
Database changed
mysql>
mysql> SELECT COUNT(*) AS total_records
    -> FROM blinkit_sales;
+---------------+
| total_records |
+---------------+
|          8523 |
+---------------+
1 row in set (0.01 sec)

mysql>
mysql> SELECT
    ->     ROUND(SUM(sales), 2) AS total_sales
    -> FROM blinkit_sales;
+-------------+
| total_sales |
+-------------+
|  1201681.49 |
+-------------+
1 row in set (0.01 sec)

mysql> notee;
Outfile disabled.
mysql> exit;
Bye

C:\Users\sowmy>notepad C:\Users\sowmy\Downloads\blinkit_analysis.sql

C:\Users\sowmy>