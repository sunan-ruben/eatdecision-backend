-- 修复历史乱码（UTF-8 文本被按 latin1 错误写入后产生的 mojibake）
-- 使用前请先备份数据库。

USE eatdecision;

START TRANSACTION;

-- 1) 备份原表（按需保留）
CREATE TABLE IF NOT EXISTS restaurant_backup_20260308 AS
SELECT * FROM restaurant;

-- 2) 预览将被修复的数据（含西文扩展字符且不含中文）
SELECT id, name, reason, category
FROM restaurant
WHERE name REGEXP '[À-ÿ]' AND name NOT REGEXP '[一-龥]';

-- 3) 执行修复
UPDATE restaurant
SET
  name = CONVERT(CAST(CONVERT(name USING latin1) AS BINARY) USING utf8mb4),
  reason = CONVERT(CAST(CONVERT(reason USING latin1) AS BINARY) USING utf8mb4),
  category = CONVERT(CAST(CONVERT(category USING latin1) AS BINARY) USING utf8mb4)
WHERE name REGEXP '[À-ÿ]' AND name NOT REGEXP '[一-龥]';

-- 4) 验证结果
SELECT id, name, reason, category
FROM restaurant
ORDER BY id
LIMIT 20;

COMMIT;
