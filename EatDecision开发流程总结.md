# EatDecision 小程序研发流程总结

## 项目概述

EatDecision 是一个微信小程序，用户输入预算和用餐人数，系统推荐合适的餐厅。项目分为后端服务和小程序前端两个工程。

## 技术栈

| 层级 | 技术 |
|------|------|
| 后端 | Spring Boot 3.2.5 + MyBatis-Plus + MySQL 8.0 |
| 前端 | 微信小程序原生开发 |
| 数据库 | Docker 运行的 MySQL 8.0 |
| 构建工具 | Maven（使用阿里云镜像） |

## 研发流程

### 1. 需求与设计（Kiro Spec 驱动）

使用 Kiro 的 Spec 功能，按 requirements-first 工作流：
- 先编写 `requirements.md`（用户故事 + 验收标准）
- 再生成 `design.md`（技术架构 + 接口设计 + 数据库设计）
- 最后生成 `tasks.md`（可执行的实现任务清单）

Spec 文件位置：`.kiro/specs/wechat-miniapp-food-recommendation/`

### 2. 代码生成与实现

由 Kiro 根据 tasks.md 自动执行所有非测试任务，生成了两个工程：

**后端 `eatdecision-backend/`：**
- SpringBoot 启动类、Controller、Service、Mapper
- 数据模型（Restaurant、RecommendRequest、ApiResponse）
- 全局异常处理、CORS 配置、请求日志拦截器
- 数据库初始化脚本（含测试数据）
- 部署配置（Nginx、Systemd）

**前端 `eatdecision-miniapp/`：**
- 首页（预算输入 + 人数选择 + 推荐结果展示）
- 全局配置（app.json、app.js、project.config.json）

### 3. 本地环境搭建

#### 3.1 MySQL（Docker）
```bash
docker run -d --name mysql-local -p 3306:3306 \
  -e MYSQL_ROOT_PASSWORD=root \
  mysql:8.0 \
  --character-set-server=utf8mb4 \
  --collation-server=utf8mb4_general_ci
```

导入数据时必须指定编码，否则中文会乱码：
```bash
docker exec -i mysql-local mysql -uroot -proot \
  --default-character-set=utf8mb4 < src/main/resources/schema.sql
```

#### 3.2 Maven 仓库切换

公司 Maven 指向内网 Nexus（172.16.131.25），在家无法访问。解决方案：
- 创建 `~/.m2/settings-personal.xml`（使用阿里云镜像）
- 在 `~/.zshrc` 添加别名：`alias pmvn="mvn -s ~/.m2/settings-personal.xml"`
- 个人项目用 `pmvn`，公司项目用 `mvn`

#### 3.3 启动后端
```bash
cd eatdecision-backend
pmvn spring-boot:run
```

#### 3.4 小程序调试
- 用微信开发者工具打开 `eatdecision-miniapp/` 目录
- `project.config.json` 中 `urlCheck` 设为 `false`
- `app.js` 中 `apiBaseUrl` 设为 `http://localhost:8080`

## 踩坑记录

### 坑1：Lombok 编译失败
Lombok 注解（@Data、@Slf4j）未被处理，需确保 Maven 编译插件正确配置 annotation processor。

### 坑2：中文乱码（mojibake）
**现象**：接口返回的中文是乱码（如 `å¤–å©†å®¶`）

**根因**：不是接口序列化问题，而是数据入库时 MySQL 客户端编码不对，数据存进去就已经是乱码。

**修复**：
1. Docker 启动 MySQL 时指定 `--character-set-server=utf8mb4`
2. 导入 SQL 时加 `--default-character-set=utf8mb4`
3. `application.yml` 加 `server.servlet.encoding.force: true`
4. Controller 加 `produces = "application/json;charset=UTF-8"`
5. 删掉旧容器，重建并重新导入数据

### 坑3：端口占用
`mvn spring-boot:run` 启动后，用 `Ctrl+C` 停止。如果终端关了：
```bash
kill -9 $(lsof -i :8080 -t)
```

### 坑4：小程序域名校验
**现象**：`localhost 不在 request 合法域名列表中`

**修复**：`project.config.json` 中 `"urlCheck": false`，并在开发者工具「详情→本地设置」勾选不校验域名。

### 坑5：Git push 失败
- `源引用规格 main 没有匹配`：本地分支名是 master 不是 main，用 `git push -u origin master`
- `仓库未找到`：需要先在 GitHub 上手动创建仓库
- `源引用规格 master 没有匹配`：还没 commit，先 `git add . && git commit -m "init"`

## Git 仓库

| 工程 | 仓库地址 |
|------|---------|
| 后端 | https://github.com/hanrubiao/eatdecision-backend |
| 前端 | https://github.com/hanrubiao/eatdecision-miniapp |

## 效率工具

- **Kiro Spec**：需求→设计→任务，结构化驱动开发
- **Kiro Hook**：创建了 `Git Auto Commit & Push` hook，一键完成 git add/commit/push
  - 工作区级：`.kiro/hooks/git-auto-commit.hook.json`
  - 全局级：复制到 `~/.kiro/hooks/` 即可所有工作区生效
