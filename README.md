# hero-ddz-multigame-platform,全栈多人在线棋牌大厅平台，斗地主源码，扎金花源码，牛牛源码，红黑大战，龙虎斗，捕鱼源码，百人牛牛，龙虎斗：Cocos2d-x Lua客户端、Erlang/OTP多节点服务器、PHP管理后台、MySQL。提供演示APK和商业源码授权


# 英雄斗地主多游戏平台

**一套完整、可运行的多人在线休闲游戏平台：Cocos2d-x Lua 客户端 + Erlang/OTP 服务端 + PHP 运营后台 + MySQL。**

> 英雄斗地主：一套完整可运行的多人在线休闲游戏平台，包含客户端、服务端、运营后台、数据库与部署文档。

![license](https://img.shields.io/badge/license-Commercial%20Source%20License-blue)
![client](https://img.shields.io/badge/client-Cocos2d--x%203.12%20%2F%20Lua-orange)
![server](https://img.shields.io/badge/server-Erlang%2FOTP%2018.3-red)
![admin](https://img.shields.io/badge/admin-PHP%20%2F%20Kohana-purple)
![database](https://img.shields.io/badge/database-MySQL%205.7-informational)

## 这是什么？

英雄斗地主是一套面向多游戏休闲棋牌与街机大厅的全栈平台：

- **斗地主（Dou Dizhu）**
- **拼三张（Pai San Zhang）**
- **拼十（Pai Shi）**
- **百人牛牛（Hundred-Person Bull）**
- **千炮捕鱼（Thousand-Cannon Fishing）**
- **龙虎斗（Dragon-Tiger）**
- **红黑大战（Red-Black Battle）**

它不是 UI 演示。项目包含认证、大厅、房间、匹配、机器人对手、结算、续局流程、模拟充值、活动、公告、排行榜、转盘奖励、金猪奖励，以及独立的运营管理后台。

## 项目亮点

- **全栈**：Android 客户端、Erlang 游戏服务端、PHP 管理后台、MySQL 数据库结构、部署文档。
- **多游戏大厅**：七款可玩游戏共用一套账号、大厅、充值、活动和运营系统。
- **真实多人架构**：中心服、网关、游戏服和 AI 节点；自定义 TCP 二进制协议；房间/玩家进程。
- **运营后台**：服务器/区服/数据库配置、实时统计、玩家、充值、活动、公告、菜单与权限。
- **便于演示**：测试账号、模拟支付模式、一键 APK 构建说明，以及有文档的虚拟机部署。
- **工程深度**：协议兼容性修复、断线重连处理、房间状态同步、后台统计、数据库结构迁移、部署排障。

## 截图

> 请用存放在 `docs/images/` 中的截图替换这些占位符。

| 大厅 | 斗地主 | 小游戏 |
|---|---|---|
| ![lobby](docs/images/lobby.png) | ![doudizhu](docs/images/doudizhu.png) | ![minigames](docs/images/minigames.png) |

| 后台仪表盘 | 充值 | 运营 |
|---|---|---|
| ![admin](docs/images/admin-dashboard.png) | ![recharge](docs/images/recharge.png) | ![operations](docs/images/operations.png) |

## 架构

```text
Android / Cocos2d-x Lua 客户端
            |
            | TCP（自定义二进制协议）
            v
      game_gateway
            |
            v
   center_server  <------>  game_server  <---->  game_ai
            |                   |
            +---------+---------+
                      |
                    MySQL
                      |
              PHP / Kohana 管理后台
                      |
                  Apache
```

### 服务端节点

| 节点 | 职责 |
|---|---|
| `center_server` | 登录、账号、中心共享数据 |
| `game_gateway` | 客户端入口、会话路由、游戏服转发 |
| `game_server` | 玩家进程、房间、棋牌/街机逻辑、充值 |
| `game_ai` | 机器人与游戏 AI |

## 技术栈

| 层级 | 技术 |
|---|---|
| 客户端 | Cocos2d-x 3.12、Lua 5.1、Android 原生壳、Ant 构建 |
| 实时服务端 | Erlang/OTP 18.3 |
| 协议 | 自定义 TCP 二进制协议、带版本的消息记录 |
| 数据库 | MySQL 5.7 |
| 管理后台 | PHP + Kohana + Apache |
| 构建 | Android APK 用 Ant；服务端用 Erlang `erlc` / Emakefile |
| 环境 | Linux 虚拟机 + MySQL + Apache；客户端构建用 Windows 工作站 |

## 仓库结构

```text
client/                         Android 客户端源码（Cocos2d-x Lua）
server/                         Erlang 服务端源码与模块
admin/                          PHP/Kohana 运营后台
database/                       数据库结构 / 部署数据库导出
docs/                           架构、构建、部署、运营文档
marketing/                      公开发布与授权文案
README.md
```

## 功能拆解

### 玩家端

- 账号/密码与游客登录
- 含七款游戏的大厅
- 房间选择、准备/开始、匹配、机器人玩家
- 棋牌/街机玩法与结算
- 续局与离开房间流程
- 带模拟支付模式的充值入口
- 活动、公告、排行榜、转盘奖励、金猪奖励
- 个人资料与玩家信息弹窗

### 运营端

- 服务器 / 区服 / 数据库配置
- 实时玩家与在线统计
- 玩家查询与管理
- 充值与活动运营
- 公告 / 活动配置
- 菜单与权限组管理
- 含汇总/统计页面的管理后台仪表盘

## 快速开始

### 1. 演示

- APK：见 [Releases](../../releases)
- 演示账号：`<demo-user> / <demo-password>`（在私有交付包中提供，不在本公开仓库中）
- 后台演示：`<demo-admin-url>`（请勿发布真实生产凭据）

### 2. 构建 Android 客户端

```bat
cd client\GameRoom\frameworks\runtime-src\proj.android-chanel
ant debug
```

输出：

```text
bin\GameRoomChanel-debug.apk
```

### 3. 编译并运行服务端

完整的构建与部署说明见：

- [服务端源码与编译部署说明](docs/03_服务器源码与编译部署说明.md)

典型流程：

```bash
cd /root/ddz/20180627
/opt/erlang18/bin/erlc -I include -I include/record -I include/proto -o ebin src/lib/lib_recharge.erl
bash /root/ddz/start_ddz.sh
```

### 4. 管理后台

- 语言：PHP
- 框架：Kohana
- Web 服务器：Apache


## 工程说明

以下几个领域使该项目成为一个有价值的量产案例：

1. **多节点 Erlang 游戏架构** —— 中心、网关、游戏和 AI 节点，含房间/玩家进程。
2. **协议演进** —— 客户端与服务端消息布局必须对齐；旧客户端可能因新字段而崩溃，因此项目保留兼容性保护。
3. **玩家进程隔离** —— 充值与房间操作不得导致整个玩家进程崩溃；输入与配置必须校验。
4. **运营后台** —— 菜单权限、数据库映射、实时统计与缺失结构处理。
5. **发布卫生** —— 公开发布前必须移除凭据、令牌、私钥与玩家数据。

## 商业授权 / 源码获取

本仓库是**公开展示页**。完整源码包——客户端、服务端、后台、数据库、部署脚本与文档——以**商业源码授权**方式提供给需要部署、定制或按协议转售的团队和公司。

**可包含内容**

- 完整客户端/服务端/后台/数据库源码
- 演示环境与测试账号
- 部署文档与构建脚本
- 定制 / 白标 / 功能开发选项
- 商业支持与交付

**授权边界**

- 未经授权不得再分发完整源码包
- 未经书面协议不得转售或再授权
- 第三方 SDK、字体、资源与 SDK 账号仍受其自身许可约束
- 买方负责当地法律、年龄限制、平台规则及任何所需牌照


```

> 请勿就盗版、赌博、绕过平台审核或非法运营联系作者。演示使用模拟充值，不提供真钱赌博。

## 免责声明

本项目用于技术学习与合法商业合作，不保证应用商店审核通过或收益。模拟充值不是真实支付。任何生产部署都必须遵守适用法律、年龄限制、隐私规则及第三方 SDK 条款。

## 中文简介

英雄斗地主是一套完整可运行的多人在线休闲游戏平台：Cocos2d-x Lua 客户端、Erlang/OTP 多节点服务端、PHP/Kohana 运营后台、MySQL 数据库和完整部署文档。平台包含斗地主、拼三张、拼十、百人牛牛、千炮捕鱼、龙虎斗、红黑大战，覆盖大厅、房间、机器人、结算、模拟充值、活动、公告、转盘、金猪、排行榜及后台运营功能。

本仓库是项目展示页；完整源码包按商业授权方式交付。请勿在公开仓库提交后台密码、数据库密码、服务器 IP、签名证书、第三方 SDK 密钥或玩家数据。
