# ptbems-api

实践教学基地设备管理系统的后端 API，配合前端项目 [ptbems-web](https://github.com/jdeng1999/ptbems-web) 使用。

系统面向高校实践教学基地，提供设备台账、设备借用申请与审批、归还入库/维修/报废、用户与角色权限、操作日志、借用统计与绩效计分策略等能力。后端以 REST 接口形式提供数据，登录状态通过 Redis 中的 token 维持。

## 技术栈

| 类别 | 技术 |
| --- | --- |
| 运行环境 | Java 8、Maven 3.9+ |
| 基础框架 | Spring Boot 2.4.1（Web、Security、AOP、Cache、Thymeleaf、DevTools） |
| 持久层 | MyBatis-Plus 3.3.2、mybatis-spring-boot-starter 2.1.4、mprelation 0.0.3.2-RELEASE |
| 数据库 | MySQL 8、Druid 1.1.22 |
| 缓存/会话 | Redis 6、Jedis 3.3.0 |
| 安全 | Spring Security、自定义 Token 过滤器、URL 权限决策 |
| 其他 | Lombok、fastjson 1.2.31、pinyin4j 2.5.0、七牛云 Java SDK 7.4.0 |
| 构建插件 | Spring Boot Maven Plugin |

## 项目结构

```text
ptbems-api/
├─ ems/                                 后端 Maven 模块
│  ├─ pom.xml
│  ├─ src/main/java/top/dj/
│  │  ├─ EmsbootApplication.java        启动类
│  │  ├─ controller/                    REST 接口
│  │  ├─ service/、service/impl/        业务逻辑
│  │  ├─ mapper/                        MyBatis-Plus Mapper
│  │  ├─ POJO/                          DO / DTO / VO
│  │  ├─ config/                        Security、Redis、MyBatis-Plus、CORS 等配置
│  │  ├─ component/                     认证、鉴权组件
│  │  ├─ filter/                        Token 校验、登录过滤
│  │  ├─ interceptor/                   URL 权限拦截
│  │  ├─ handler/                       登录、登出、异常处理
│  │  ├─ aop/                           操作日志切面
│  │  └─ utils/                         通用工具
│  └─ src/main/resources/
│     ├─ application.yml                端口、数据源、Redis 等配置
│     ├─ application.properties         日志级别等配置
│     └─ db/practice_teaching_base_ems.sql
└─ init/README.md                       本地启动与数据库导入说明
```

## 核心功能

### 登录认证与会话

- `POST /login` 校验登录名和密码，登录成功后生成 token，并将用户信息写入 Redis（默认有效期 1 天）。
- 前端在请求头 `token` 中携带令牌，`TokenVerifyFilter` 从 Redis 恢复登录用户并写入 Spring Security 上下文。
- `/login`、`/register`、`/logout`、`/api/homeData` 等接口允许匿名访问，其余接口需要登录。
- 全局开启 CORS，便于前后端分离部署。

### 用户、角色与权限

- 用户管理：分页查询、条件查询、新增、修改、删除、修改密码、头像上传。
- 角色与权限：`ems_user_role`、`ems_role_per` 维护用户-角色、角色-权限关系。
- 系统内置 `ROLE_VISITOR`（普通用户）、`ROLE_ADMIN`（实践室管理员）、`ROLE_SUPERADMIN`（超级管理员）、`ROLE_ANONYMOUS` 等角色。
- 超级管理员拥有全部接口权限；普通管理员按所属实践室管理设备。

### 设备台账

- 设备信息的增删改查、分页与条件查询。
- 设备分类、设备状态、使用方向、实践室等基础数据维护。
- 查询指定实践室当前用户、设备负责人等信息。
- 支持设备图片和文件上传（七牛云 SDK，需配置可用的七牛云账号）。

### 借用申请与审批

围绕设备借用形成完整状态流转：

- 普通用户提交借用申请（数量、使用方向、使用时间、借用天数、备注）。
- 管理员查看待审批记录，执行通过、拒绝、重新申请、取消等操作。
- 用户开始使用、归还设备。
- 管理员对归还设备执行入库、部分入库、维修、部分维修、报废、部分报废，并记录操作日志。
- 提供待审批、使用中、已归还、已入库、维修中、已报废等列表接口。

### 日志与统计

- `LogAspect` 通过 AOP 记录关键操作，`/log` 提供分页日志查询。
- `/equApprovalLog` 提供借用总次数、借用总数量、使用方向评分、绩效计分策略查询与保存等统计接口。

## 运行说明

### 环境要求

- JDK 8
- Maven 3.9+
- MySQL 8，默认账号 `root / 123456`
- Redis 6，默认 `127.0.0.1:6379`，无密码

### 1. 初始化数据库

项目已附带完整数据库脚本：

```text
ems/src/main/resources/db/practice_teaching_base_ems.sql
```

```bash
mysql -uroot -p123456 -e "CREATE DATABASE practice_teaching_base_ems DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;"
mysql -uroot -p123456 --default-character-set=utf8mb4 practice_teaching_base_ems < ems/src/main/resources/db/practice_teaching_base_ems.sql
```

脚本包含表结构、基础字典数据和演示数据（用户、设备、申请记录等）。

### 2. 修改配置

配置文件：`ems/src/main/resources/application.yml`

```yaml
server:
  port: 8081

spring:
  datasource:
    username: root
    password: 123456
    url: jdbc:mysql://localhost:3306/practice_teaching_base_ems?serverTimezone=Asia/Shanghai&useUnicode=true&allowMultiQueries=true&rewriteBatchedStatements=true
  redis:
    host: 127.0.0.1
    port: 6379
    password:
```

如本机 MySQL、Redis 的账号或端口不同，修改对应配置即可。

### 3. 启动后端

```bash
cd ems
mvn -DskipTests package
java -jar target/ptbems-api-0.0.1.jar
```

启动后接口地址为 `http://localhost:8081`。

### 测试账号

数据库脚本内置了演示账号，登录密码均为 `654321a`：

| 账号 | 角色 |
| --- | --- |
| djosimon | 超级管理员（同时具有 VISITOR / ADMIN / SUPERADMIN） |
| tom666 | 实践室管理员 |
| jerry666 | 普通用户 |

> 前端登录表单要求密码同时包含字母和数字，因此纯数字密码无法通过前端校验。

## 相关说明

- 前端项目默认通过 `http://localhost:8081` 调用本服务，修改端口时需同步调整前端 `src/api` 下的接口地址。
- 图片上传依赖七牛云配置；未配置可用账号时，不影响设备、用户、审批等核心功能。
- Swagger 配置在当前代码中处于注释状态，默认不启用。
