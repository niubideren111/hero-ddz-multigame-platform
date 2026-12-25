# 英雄鬥地主 hero-ddz-multigame-platform｜鬥地主·紮金花·棋牌大廳源碼平台

**多人在線棋牌大廳：Cocos2d-x Lua 用戶端 + Erlang/OTP 多節點伺服器 + PHP 運營後台 + MySQL。**

[简体中文](README.md) | [繁體中文](README.zh-TW.md) | [English](README.en.md)

**在線展示 / Live site：** [简体中文](https://github.com/niubideren111/hero-ddz-multigame-platform/) · [繁體中文](https://github.com/niubideren111/hero-ddz-multigame-platform/zh-TW.html) · [English](https://github.com/niubideren111/hero-ddz-multigame-platform/en.html)

---

## 你想找的是不是這些

- 鬥地主源碼，能跑完整對局、結算、續局
- 紮金花（拼三張）源碼，帶房間、匹配、機器人
- 棋牌大廳源碼，多遊戲共用帳號和後台
- 牛牛、紅黑大戰、龍虎鬥、捕魚，一套大廳全帶
- 運營後台，能看即時資料、玩家、儲值、活動
- 部署文件 + 演示 APK，不是只有幾張截圖

## 七款遊戲

鬥地主 · 紮金花（拼三張）· 拼十 · 百人牛牛 · 千炮捕魚 · 龍虎鬥 · 紅黑大戰

## 大廳裡有什麼

帳號登入 → 大廳選遊戲 → 房間/匹配 → 機器人補位 → 對局 → 結算 → 續局/離開 → 模擬儲值 → 活動/公告/排行榜/轉盤/金豬。

運營後台：伺服器設定、即時在線、玩家查詢、儲值紀錄、活動公告、選單權限。

## 技術底座

| 層 | 技術 |
|---|---|
| 用戶端 | Cocos2d-x 3.12 + Lua，Android |
| 伺服器 | Erlang/OTP 18.3，center / gateway / game / AI 四節點 |
| 協定 | 自訂 TCP 二進位協定，帶版本 |
| 資料庫 | MySQL 5.7 |
| 後台 | PHP + Kohana + Apache |

## 為什麼不是 Demo

- 玩家行程隔離：儲值和房間操作失敗不拖垮整個玩家行程
- 協定相容：舊用戶端遇到新欄位有保護分支
- 斷線重連：房間狀態快照，重連可恢復
- 後台能用：即時統計、玩家管理、活動設定不是擺設

## 介面預覽

<table>
  <tr>
    <td><img src="docs/assets/Screenshots/1111.png" alt="英雄鬥地主大廳"><br/></td>
    <td><img src="docs/assets/Screenshots/2323.png" alt="鬥地主牌局"><br/></td>
  </tr>
  <tr>
    <td><img src="docs/assets/Screenshots/3333.png" alt="棋牌小遊戲大廳"><br/></td>
    <td><img src="docs/assets/Screenshots/66666.png" alt="遊戲介面"><br/></td>
  </tr>
  <tr>
    <td><img src="docs/assets/Screenshots/77777.png" alt="活動介面"><br/></td>
    <td><img src="docs/assets/Screenshots/55555.png" alt="遊戲大廳"><br/></td>
  </tr>
  <tr>
    <td><img src="docs/assets/Screenshots/444444.png" alt="結算與活動"><br/></td>
    <td><img src="docs/assets/Screenshots/88888.png" alt="遊戲介面"><br/></td>
  </tr>
  <tr>
    <td><img src="docs/assets/Screenshots/9999.png" alt="遊戲桌面"><br/></td>
    <td><img src="docs/assets/Screenshots/9001.png" alt="遊戲畫面"><br/></td>
  </tr>
</table>

## 演示、源碼與商業合作

- Releases / 演示 APK：<https://github.com/alibabamayun888/ddz-zhajinhua-card-lobby/releases>
- 公開倉庫是專案展示頁；完整用戶端、伺服器、運營後台、資料庫和部署文件按商業授權方式交付。
- 支援品牌替換、介面調整、玩法訂製、後台擴展和部署協助。
- Telegram：[@fox_lovemyself)](https://t.me/fox_lovemyself))


## 合規

不提供賭博、私服、外掛、破解或平台審核規避服務。商用需自行取得資質並遵守當地法律與平台規則。演示環境使用模擬儲值，不涉及真實貨幣。未成年人請勿使用。

## 搜尋關鍵詞

鬥地主源碼 · 紮金花源碼 · 拼三張源碼 · 棋牌大廳源碼 · 牛牛源碼 · 紅黑大戰源碼 · 龍虎鬥源碼 · 捕魚源碼 · 多人在線棋牌 · Cocos2d-x · Erlang 遊戲伺服器 · 匹配系統 · 機器人玩家 · 運營後台

---

## 其他語言 / Other languages

- [简体中文 README](README.md)
- [English README](README.en.md)
