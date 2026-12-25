# Hero DDZ hero-ddz-multigame-platform — Dou Dizhu, Zha Jin Hua & Card Game Lobby Source

**Multiplayer card-game lobby: Cocos2d-x Lua client + Erlang/OTP multi-node server + PHP operations admin + MySQL.**

[简体中文](README.md) | [繁體中文](README.zh-TW.md) | [English](README.en.md)

**Live site:** [简体中文](https://github.com/niubideren111/hero-ddz-multigame-platform/) · [繁體中文](https://github.com/niubideren111/hero-ddz-multigame-platform/zh-TW.html) · [English](https://github.com/niubideren111/hero-ddz-multigame-platform/en.html)

---

## Looking for one of these?

- Dou Dizhu source with full rounds, settlement and continue-game
- Zha Jin Hua (Pai San Zhang) source with rooms, matchmaking and robots
- Card-game lobby source with shared accounts and admin
- Bull, Red-Black, Dragon-Tiger and Fishing in one lobby
- Operations admin with real-time data, players, recharge and activities
- Deployment docs and demo APK — not just screenshots

## Seven games

Dou Dizhu · Zha Jin Hua (Pai San Zhang) · Pai Shi · Hundred-Person Bull · Fishing · Dragon-Tiger · Red-Black Battle

## What is in the lobby

Account login → choose a game → room/matchmaking → robot fill → play → settlement → continue/leave → simulated recharge → activities, notices, rankings, reward wheel and gold-pig rewards.

Operations admin: server configuration, real-time online data, player lookup, recharge records, activities, notices, menus and permissions.

## Tech stack

| Layer | Technology |
|---|---|
| Client | Cocos2d-x 3.12 + Lua, Android |
| Server | Erlang/OTP 18.3, four nodes: center / gateway / game / AI |
| Protocol | Custom TCP binary protocol with versioning |
| Database | MySQL 5.7 |
| Admin | PHP + Kohana + Apache |

## Why this is not a demo-only project

- Player-process isolation: a recharge or room failure does not take down the whole player process
- Protocol compatibility: guarded branches for old clients receiving new fields
- Reconnect support: room-state snapshots allow recovery after a reconnect
- A working admin: real-time statistics, player management and activity configuration

## Screenshots

<table>
  <tr>
    <td><img src="docs/assets/Screenshots/1111.png" alt="Hero DDZ lobby"><br/></td>
    <td><img src="docs/assets/Screenshots/2323.png" alt="Dou Dizhu table"><br/></td>
  </tr>
  <tr>
    <td><img src="docs/assets/Screenshots/3333.png" alt="Card game lobby"><br/></td>
    <td><img src="docs/assets/Screenshots/66666.png" alt="Game screen"><br/></td>
  </tr>
  <tr>
    <td><img src="docs/assets/Screenshots/77777.png" alt="Activity screen"><br/></td>
    <td><img src="docs/assets/Screenshots/55555.png" alt="Game lobby"><br/></td>
  </tr>
  <tr>
    <td><img src="docs/assets/Screenshots/444444.png" alt="Settlement and activity screen"><br/></td>
    <td><img src="docs/assets/Screenshots/88888.png" alt="Game screen"><br/></td>
  </tr>
  <tr>
    <td><img src="docs/assets/Screenshots/9999.png" alt="Game table"><br/></td>
    <td><img src="docs/assets/Screenshots/9001.png" alt="Game screen"><br/></td>
  </tr>
</table>

## Demo, source and commercial cooperation

- Releases / demo APK: <https://github.com/niubideren111/hero-ddz-multigame-platform/releases>
- The public repository is a showcase. The full client, server, operations admin, database and deployment documentation are available under a commercial source license.
- Options include white-label, UI changes, custom gameplay, admin extensions and deployment support.
- Telegram: [@@fox_lovemyself(https://t.me/fox_lovemyself)


## Compliance

No real-money gambling, private servers, cheats, cracks or platform-review bypass is provided. Production use must obtain the required qualifications and comply with local laws and platform rules. The demo uses simulated recharge only. Minors must not use it.

## Search keywords

Dou Dizhu source · Zha Jin Hua source · Pai San Zhang source · card game lobby source · bull game source · Red-Black source · Dragon-Tiger source · fishing game source · multiplayer card game · Cocos2d-x · Erlang game server · matchmaking · robot players · operations admin

---

## Other languages

- [简体中文 README](README.md)
- [繁體中文 README](README.zh-TW.md)
