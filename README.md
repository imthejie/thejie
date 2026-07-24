# MateMatch - 伙伴匹配系统


一个移动端风格的 Web 应用后端，帮助用户寻找志同道合的伙伴。功能包括用户注册登录、标签检索、相似用户推荐以及队伍管理。

## 功能特性

- **用户系统**：注册、登录、注销、个人信息管理
- **标签检索**：按标签搜索用户，支持内存级过滤
- **智能匹配**：基于编辑距离算法推荐相似用户
- **队伍管理**：创建队伍、加密队伍密码加入、退出、解散
- **分布式 Session**：基于 Redis 的 Session 共享
- **缓存预热**：定时预加载用户推荐数据
- **分布式锁**：基于 Redisson 的并发安全加队控制
- **安全认证**：BCrypt 密码哈希

## 技术栈

### 后端
- Java 8 + Spring Boot 2.6.x
- MySQL + MyBatis-Plus
- Redis（Spring Data Redis + Spring Session）
- Redisson（分布式锁）
- Spring Security Crypto（BCrypt 加密）
- Easy Excel（数据导入）
- Swagger + Knife4j（API 文档）
- Gson（JSON 序列化）
- 编辑距离匹配算法


## 项目结构

```
src/
├── main/java/com/matematch/
│   ├── MateMatchApplication.java    # Spring Boot 启动类
│   ├── common/                      # 通用工具类（BaseResponse、ErrorCode 等）
│   ├── config/                      # Spring 配置（MyBatis-Plus、Redis、Swagger、CORS、安全）
│   ├── constant/                    # 常量定义（用户角色等）
│   ├── controller/                  # REST 控制器（User、Team）
│   ├── exception/                   # 全局异常处理
│   ├── job/                         # 定时任务（缓存预热）
│   ├── mapper/                      # MyBatis 数据访问层
│   ├── model/                       # 领域模型、DTO、VO、请求体、枚举
│   ├── service/                     # 业务逻辑层
│   ├── utils/                       # 工具类（编辑距离算法）
│   └── once/importuser/             # 一次性数据导入工具
└── resources/
    ├── application.yml              # 开发环境配置
    ├── application-prod.yml         # 生产环境配置
    └── mapper/                      # MyBatis XML 映射文件
```

## 快速开始

### 环境要求
- JDK 8+
- MySQL 8.0+
- Redis 6.0+
- Maven 3.5+（也可使用项目自带的 Maven Wrapper `mvnw`）

### Docker 一键启动（推荐）

```bash
# 1. 克隆仓库
git clone https://github.com/imthejie/mate-match-backend.git
cd mate-match-backend

# 2. 配置环境变量
cp .env.example .env
# 根据需要修改 .env 中的密码

# 3. 启动所有服务（MySQL + Redis + App）
docker-compose up -d
```

服务启动后访问 `http://localhost:8080/api`，API 文档地址为 `http://localhost:8080/api/doc.html`。

### 手动部署

1. **克隆仓库**
```bash
git clone https://github.com/imthejie/mate-match-backend.git
cd mate-match-backend
```

2. **创建数据库**
```sql
CREATE DATABASE mate_match DEFAULT CHARACTER SET utf8mb4;
```
也可以直接导入项目提供的建表脚本：
```bash
mysql -u root -p < database/schema.sql
```

3. **配置环境变量**

复制示例文件并填入自己的配置：
```bash
cp .env.example .env
```
然后编辑 `.env` 文件，设置数据库和 Redis 的连接信息。

应用通过环境变量加载配置，所有可用变量参见 `.env.example`。本地开发时已有合理默认值，无需修改即可运行。

4. **启动应用**
```bash
# Windows
mvnw.cmd spring-boot:run

# Linux / Mac
./mvnw spring-boot:run
```

服务启动后访问 `http://localhost:8080/api`，API 文档地址为 `http://localhost:8080/api/doc.html`。

## API 接口

### 用户模块
- `POST /api/user/register` — 注册
- `POST /api/user/login` — 登录
- `POST /api/user/logout` — 注销
- `GET /api/user/current` — 获取当前用户
- `GET /api/user/search` — 搜索用户
- `GET /api/user/search/tags` — 按标签搜索
- `GET /api/user/recommend` — 获取推荐用户
- `GET /api/user/match` — 匹配相似用户
- `POST /api/user/update` — 更新个人信息
- `POST /api/user/delete` — 删除用户

### 队伍模块
- `POST /api/team/add` — 创建队伍
- `POST /api/team/update` — 更新队伍信息
- `GET /api/team/get` — 获取队伍详情
- `GET /api/team/list` — 队伍列表
- `GET /api/team/list/page` — 分页队伍列表
- `POST /api/team/join` — 加入队伍
- `POST /api/team/quit` — 退出队伍
- `POST /api/team/delete` — 解散队伍
- `GET /api/team/list/my/create` — 我创建的队伍
- `GET /api/team/list/my/join` — 我加入的队伍

## 数据库表

- `user` — 用户表
- `team` — 队伍表
- `user_team` — 用户-队伍关系表（多对多）

## 开源协议

MIT License
