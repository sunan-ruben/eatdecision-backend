-- ============================================
-- EatDecision 数据库初始化脚本
-- ============================================

-- 创建数据库
CREATE DATABASE IF NOT EXISTS eatdecision
    DEFAULT CHARACTER SET utf8mb4
    DEFAULT COLLATE utf8mb4_general_ci;

USE eatdecision;

-- 创建餐厅信息表
CREATE TABLE IF NOT EXISTS restaurant (
    id          BIGINT PRIMARY KEY AUTO_INCREMENT,
    name        VARCHAR(100) NOT NULL COMMENT '餐厅名称',
    avg_price   INT NOT NULL COMMENT '人均消费（元）',
    reason      VARCHAR(255) COMMENT '推荐理由',
    category    VARCHAR(50) COMMENT '餐厅类型',
    is_active   TINYINT(1) NOT NULL DEFAULT 1 COMMENT '是否启用',
    created_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_avg_price (avg_price)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='餐厅信息表';

-- ============================================
-- 初始测试数据（覆盖低、中、高价位）
-- ============================================

INSERT INTO restaurant (name, avg_price, reason, category) VALUES
-- 低价位（10-30元）
('沙县小吃', 15, '经济实惠，品种丰富，快速出餐', '快餐'),
('兰州拉面', 20, '手工拉面，汤鲜面劲，性价比高', '面食'),
('黄焖鸡米饭', 25, '酱香浓郁，米饭管饱，学生最爱', '快餐'),

-- 中低价位（30-60元）
('杨国福麻辣烫', 35, '自选食材，汤底醇厚，丰俭由人', '麻辣烫'),
('老乡鸡', 40, '中式快餐标杆，干净卫生，菜品稳定', '中式快餐'),
('外婆家', 55, '杭帮菜代表，环境优雅，菜品精致', '杭帮菜'),

-- 中高价位（60-120元）
('海底捞火锅', 100, '服务一流，锅底丰富，适合聚餐', '火锅'),
('西贝莜面村', 90, '西北菜系，食材新鲜，适合家庭聚餐', '西北菜'),
('全聚德烤鸭', 120, '百年老字号，正宗北京烤鸭', '烤鸭'),

-- 高价位（120元以上）
('新荣记', 300, '米其林餐厅，台州菜精品，食材顶级', '台州菜'),
('大董烤鸭', 250, '创意中餐，酥不腻烤鸭，环境高端', '创意中餐'),
('鼎泰丰', 150, '小笼包名店，精工细作，口味正宗', '台湾菜');
