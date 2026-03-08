# EatDecision Backend

微信小程序美食推荐系统后端服务。输入预算和人数，智能推荐符合条件的餐厅。

## 技术栈

- Java 17
- Spring Boot 3.2.5
- MyBatis-Plus 3.5.5
- MySQL

## 功能

- 根据预算和人数推荐餐厅（自动计算人均消费）
- 返回最多 10 家符合条件的餐厅
- 参数校验（预算 ≥ 10 元，人数 1-20 人）
- 请求日志记录
- 全局异常处理
- 跨域支持（CORS）

## API

### POST /api/recommend

请求体：
```json
{
  "budget": 200,
  "peopleCount": 3
}
```

响应：
```json
{
  "code": 200,
  "message": "success",
  "data": [
    {
      "id": 1,
      "name": "餐厅名称",
      "avgPrice": 55,
      "reason": "推荐理由",
      "category": "分类",
      "isActive": 1
    }
  ]
}
```

## 快速开始

### 1. 准备数据库

创建 MySQL 数据库 `eatdecision`，建表：

```sql
CREATE TABLE restaurant (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  avg_price INT NOT NULL,
  reason VARCHAR(500),
  category VARCHAR(50),
  is_active TINYINT DEFAULT 1
) DEFAULT CHARSET=utf8mb4;
```

### 2. 修改配置

编辑 `src/main/resources/application.yml`，修改数据库连接信息。

### 3. 启动

```bash
./mvnw spring-boot:run
```

服务默认运行在 `http://localhost:8080`。

## 项目结构

```
src/main/java/com/eatdecision/
├── EatDecisionApplication.java    # 启动类
├── controller/                    # 接口层
│   └── RecommendController.java
├── service/                       # 业务层
│   └── RecommendService.java
├── mapper/                        # 数据访问层
│   └── RestaurantMapper.java
├── model/                         # 数据模型
│   ├── Restaurant.java
│   ├── RecommendRequest.java
│   └── ApiResponse.java
├── config/                        # 配置
│   ├── CorsConfig.java
│   └── RequestLogInterceptor.java
└── exception/                     # 异常处理
    ├── GlobalExceptionHandler.java
    └── BusinessException.java
```

## 部署

项目提供了 systemd 服务配置和 Nginx 配置，详见 `deploy/` 目录。

## 关联前端

[eatdecision-miniapp](https://github.com/hanrubiao/eatdecision-miniapp)

## License

MIT
