# EMS 本地启动说明

## 端口

| 服务 | 端口 | 说明 |
| --- | --- | --- |
| 后端 emsboot | 8081 | 原 8080 被本机 Jetty 进程占用，已改为 8081 |
| 前端 vue-element-admin | 9527 | vue-cli dev server |

前端 `src` 中写死的 `http://localhost:8080` 已统一替换为 `http://localhost:8081`。
后端端口在 `ems/src/main/resources/application.yml` 的 `server.port`。

## 依赖

- JDK 8（`E:\dev\java\jdk\jdk_8.461`）
- Maven 3.9+
- MySQL 8（`root/123456`，数据库 `practice_teaching_base_ems`）
- Redis（`127.0.0.1:6379`，无密码）

## 导入数据库

数据库脚本位于后端资源目录：`ems/src/main/resources/db/practice_teaching_base_ems.sql`

```powershell
& 'E:\dev\mysql\mysql-8.0.43-winx64\bin\mysql.exe' -uroot -p123456 -e "DROP DATABASE IF EXISTS practice_teaching_base_ems; CREATE DATABASE practice_teaching_base_ems DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;"

cmd /c "E:\dev\mysql\mysql-8.0.43-winx64\bin\mysql.exe -uroot -p123456 --default-character-set=utf8mb4 practice_teaching_base_ems < ""E:\workplace\me\emsboot\ems\src\main\resources\db\practice_teaching_base_ems.sql"""
```

脚本为 Navicat 导出的数据 + 结构，共 22 张表，包含 171 个用户、162 台设备。

## 启动后端

```powershell
$env:JAVA_HOME='E:\dev\java\jdk\jdk_8.461'
$env:Path="$env:JAVA_HOME\bin;$env:Path"
cd E:\workplace\me\emsboot\ems
mvn -DskipTests package
java -jar target\emsboot-0.0.1.jar
```

## 启动前端

```powershell
cd E:\workplace\me\vue-element-admin
npm install --legacy-peer-deps --allow-git=all
$env:NODE_OPTIONS='--openssl-legacy-provider'
npm run dev
```

## 测试账号

数据来自导入脚本：

| 账号 | 密码 | 角色 |
| --- | --- | --- |
| djosimon | 654321a | 超级管理员（同时拥有 VISITOR / ADMIN / SUPERADMIN） |
| tom666 | 654321a | 实践室管理员 |
| jerry666 | 654321a | 普通用户 |

> 前端登录表单要求密码同时包含字母和数字，因此像 `654321` 这种纯数字密码无法通过前端校验。
