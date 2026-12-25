# hero-ddz-multigame-platform，全棧多人在線棋牌大廳平台，鬥地主源碼，扎金花源碼，牛牛源碼，紅黑大戰，龍虎鬥，捕魚源碼，百人牛牛，龍虎鬥


# 英雄鬥地主多遊戲平台

**一套完整、可運行的多人在線休閒遊戲平台：Cocos2d-x Lua 客戶端 + Erlang/OTP 服務端 + PHP 運營後台 + MySQL。**

> 英雄鬥地主：一套完整可運行的多人在線休閒遊戲平台，包含客戶端、服務端、運營後台、資料庫與部署文件。

![license](https://img.shields.io/badge/license-Commercial%20Source%20License-blue)
![client](https://img.shields.io/badge/client-Cocos2d--x%203.12%20%2F%20Lua-orange)
![server](https://img.shields.io/badge/server-Erlang%2FOTP%2018.3-red)
![admin](https://img.shields.io/badge/admin-PHP%20%2F%20Kohana-purple)
![database](https://img.shields.io/badge/database-MySQL%205.7-informational)

## 這是什麼？

英雄鬥地主是一套面向多遊戲休閒棋牌與街機大廳的全棧平台：

- **鬥地主（Dou Dizhu）**
- **拼三張（Pai San Zhang）**
- **拼十（Pai Shi）**
- **百人牛牛（Hundred-Person Bull）**
- **千炮捕魚（Thousand-Cannon Fishing）**
- **龍虎鬥（Dragon-Tiger）**
- **紅黑大戰（Red-Black Battle）**

它不是 UI 演示。專案包含認證、大廳、房間、匹配、機器人對手、結算、續局流程、模擬儲值、活動、公告、排行榜、轉盤獎勵、金豬獎勵，以及獨立的運營管理後台。

## 專案亮點

- **全棧**：Android 客戶端、Erlang 遊戲服務端、PHP 管理後台、MySQL 資料庫結構、部署文件。
- **多遊戲大廳**：七款可玩遊戲共用一套帳號、大廳、儲值、活動和運營系統。
- **真實多人架構**：中心服、閘道、遊戲服和 AI 節點；自訂 TCP 二進位協定；房間/玩家行程。
- **運營後台**：伺服器/區服/資料庫設定、即時統計、玩家、儲值、活動、公告、選單與權限。
- **便於演示**：測試帳號、模擬支付模式、一鍵 APK 建置說明，以及有文件說明的虛擬機部署。
- **工程深度**：協定相容性修復、斷線重連處理、房間狀態同步、後台統計、資料庫結構遷移、部署排障。

## 產品截圖

![鬥地主大廳](docs/assets/Screenshots/1111.png)
![鬥地主遊戲頁面](docs/assets/Screenshots/3333.png)
![拼三張](docs/assets/Screenshots/2323.png)

![千炮捕魚](docs/assets/Screenshots/444444.png)
!(docs/assets/Screenshots/55555.png)


![拼十](docs/assets/Screenshots/66666.png)
![拼十遊戲中]((docs/assets/Screenshots/77777.png)

![龍虎鬥](docs/assets/Screenshots/88888.png)
![百人牛牛](docs/assets/Screenshots/901.png)
![百人牛牛](docs/assets/Screenshots/9999.png)


## 聯絡方式


Telegram：@fox_lovemyself


## 架構

```text
Android / Cocos2d-x Lua 客戶端
            |
            | TCP（自訂二進位協定）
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
              PHP / Kohana 管理後台
                      |
                  Apache