# user-lab · 实验一 后端工程

《团队规范项目实训》实验一：使用 Spring Boot 3.5.0 + MyBatis + MySQL 8 实现用户信息（users 表）的增删改查，并用内嵌 Tomcat 运行、打成可执行 jar。

## 目录结构

```
user-lab/
├─ backend/
│  ├─ pom.xml                                  依赖与构建（Spring Boot 3.5.0 / MyBatis 3.0.4 / MySQL 驱动）
│  ├─ src/main/java/com/example/userlab/
│  │  ├─ UserLabApplication.java               启动类
│  │  ├─ User.java                             实体 + 校验注解
│  │  ├─ UserMapper.java                       MyBatis 映射（注解 SQL）
│  │  ├─ UserService.java                      业务层（不存在抛 404）
│  │  └─ UserController.java                   REST 接口
│  ├─ src/main/resources/application.yml       数据源（账户密码取自环境变量）
│  └─ src/test/java/com/example/userlab/UserServiceTest.java   不依赖数据库的 Mockito 单测
└─ docs/sql/01-init-user_lab.sql               建库、建账户、建表脚本
```

## 前置条件

- JDK 17 或更高（本机实测 JDK 21，pom 中编译目标为 17）
- Maven 3.9（或使用 IntelliJ IDEA 内置 Maven）
- MySQL 8 服务已启动，端口 3306

## 1. 初始化数据库

先按需修改脚本中的账户密码，再用 Navicat 或 mysql 客户端执行 `docs/sql/01-init-user_lab.sql`。
注意：mysql 客户端用 `source` 读取含中文路径的文件可能报 `error: 2`，此时改用 `-e` 直接执行 SQL，或把脚本放到纯英文路径。

## 2. 让程序读到数据库密码

`application.yml` 不含明文密码，通过环境变量注入（PowerShell，只对当前窗口有效）：

```powershell
$env:DB_USER = 'labuser'
$env:DB_PASSWORD = '你的实验密码'
```

在 IDEA 中运行时，打开 Run → Edit Configurations，在 Environment variables 中设置同样两个变量。

## 3. 测试、运行、打包

```powershell
cd user-lab\backend
mvn test                                  # 2 个单元测试，不需要数据库
mvn spring-boot:run                       # 内嵌 Tomcat 监听 8080
mvn clean package                         # 生成 target\backend-0.0.1-SNAPSHOT.jar
java -jar target\backend-0.0.1-SNAPSHOT.jar
```

## 4. 接口

| 方法 | 路径 | 说明 | 成功状态码 |
| --- | --- | --- | --- |
| GET | `/api/users` | 查询列表 | 200 |
| GET | `/api/users/{id}` | 查询单条 | 200（不存在 404） |
| POST | `/api/users` | 新增，请求体 `{"name":"...","email":"..."}` | 201 + Location |
| PUT | `/api/users/{id}` | 修改（以路径 id 为准） | 200 |
| DELETE | `/api/users/{id}` | 删除 | 204 |

参数不合法（空 name、非法 email、超长）返回 400；不存在的 id 返回 404。

## 说明

- 本实验没有认证与分页，属于教学最小实现；实验四会补充 Spring Security + JWT。
- 不要把数据库密码、令牌写进仓库或截图；`.gitignore` 将在实验三建立。
- 本机实际运行记录（mvn 构建日志、CRUD 验证输出）保存在上一级目录的 `_evidence` 中。
