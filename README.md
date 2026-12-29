# TFT 混音舞台 · TFT Mix Studio

云顶之弈 S10「强音争霸」与 S19「棱彩音乐盛典」的音乐玩法原型：自由选择真实弈子摆上舞台，他们的音乐羁绊实时改写 **Top 主旋律 / Chords 和声 / Drums(Bottom) 鼓点·低音** 多轨混音；中间是带时间标尺、真实波形、播放头、轨道头与 dB 读数的专业四轨音频时间线。

> 非官方粉丝项目，与 Riot Games 无关。**本仓库不包含任何 Riot/TFT 音频文件**（版权归 Riot Games 所有）；音频通过 `tools/fetch_audio.py` 从公开的粉丝提取仓库下载，仅供个人、非商业学习使用。

![S10 多轨音频台](screenshots/stage/v7-s10-timeline-spectrum.png)

![S19：作曲家解锁纳什男爵 + 一怪乐团专属层 + 独奏优先](screenshots/stage/v9-s19-baron-kda.png)

## 功能

- **S10 强音争霸**（90 BPM 原速 Late 版）
  - 60 个真实弈子形态、29 个羁绊（15 个音乐羁绊 + 14 个其他），来自 CommunityDragon TFT 13.24。
  - 未激活任何音乐羁绊时播放 **Base（Plan for the Moments）**；一旦有音乐羁绊激活，Base 整体让位，只有被羁绊提供的层发声，未被提供的层保持静音。
  - **大羁绊按官方激活档位提高占比**：K/DA、心之钢、五杀摇滚（3/5/7/10）与真实伤害（2/4/6/9）对应青铜/白银/黄金/棱彩，权重与音量随档位提升；其他羁绊只按人数参与，不按档位额外加权。
  - 独特羁绊优先：戏命师（烬）→ Top；大触打击乐（俄洛伊）、DJ娑娜 → Drums。官方口径：较小或单一羁绊（如烬）始终占据 3 层中的一层，因此 1 人档 / 单人羁绊在选层时获得远高于乐队档位的优先分。
- **S19 棱彩音乐（预览）**（94 BPM，Act1 Gold · 备战/战斗 · 作曲家解锁）
  - **16 个音乐羁绊、48 个精选弈子**：多人羁绊 7 个（高能流行、K/DA、心之钢、五杀摇滚、真实伤害、国风、电子舞曲）+ 单独弈子羁绊 9 个（8比特·厄运小姐、哥特·婕莉、探戈·崔斯特、迪斯科·努努和威朗普、制作人·娑娜、乡村音乐·阿利斯塔、情绪摇滚·阿木木、一怪乐团·纳什男爵、合成电音·盖伦）。
  - **备战 / 战斗双态切换**（音轨台标题旁的分段按钮，仅 S19）：备战使用较平静的 `act1_prep_gold` 分层，战斗使用能量更高的 `act1_battle_gold` 分层；切换时所有轨按当前拍点相位平滑交叉淡入，占层与占比规则不变。S10 音源没有独立的 prep/battle 分轨（只有 early/late），因此 S10 不显示该开关。
  - **作曲家 → 一怪乐团解锁**（S19 左栏面板）：马尔扎哈收集全部 5 件神秘乐器（五种稀有度各一件）并累计造成 60,000 伤害后，纳什男爵才会解锁；未解锁时弈子库的纳什男爵卡片锁定。解锁后可加入舞台，一怪乐团**战斗态**改用专属 `baron_monsterband_act1_combat_gold_a`（One Monster Band 专属层）；**备战态**仍用原版 `baron_bottom_*_prep_gold_a`，因为官方音源里 monsterband 只有 combat 一个文件。重置会清空乐器/伤害进度并让在阵男爵下场。
  - 三层为 Top / Chord / Bottom（映射到同一套混音引擎）；数据来自官方 S19 概览（2026-11-17）。单独弈子羁绊（1 人档）优先占住自己提供的层；其中乡村音乐/情绪摇滚只提供和声层、一怪乐团提供低音层（解锁后战斗态为专属 monsterband 层）、合成电音只提供主旋律层，其余层保持静音。
  - **独奏 / 单个羁绊高于青铜乐队（官方口径）**：S10 官方专访说“较小或者单一羁绊，比如戏命师‘烬’上场时，始终会占据 3 层音乐中的一层”；S19 官方媒体采访（InvenGlobal，2026-11-15）说独奏艺人可以在既有伴奏上加入 solo 或直接领奏、多个独奏单位会轮换。因此本页对 1 人档独奏羁绊加 `+1000` 优先分，一怪乐团（1 人档）不会输给青铜 K/DA 等乐队。官方没有公布具体数值倍率，分值是本页的确定性实现。
  - 属于预览：备战与战斗各只装了 Act1 Gold 分层（每态 16 个羁绊共 40 条 + Base bottom，合计 82 条），另加一怪乐团 monsterband 1 条，共 83 个文件；没有 bronze/silver 变体、Base 仅 bottom、未实装完整 94 弈子/其余音乐羁绊/除作曲家外的解锁任务/Early/Act2 等，详见页面帮助。
- **多轨音频时间线**
  - 四轨：Top、Chords、Drums（S19 显示为 Bottom）、Base。
  - 每条轨显示当前所选羁绊/Base 的**真实分轨波形**（离线峰值）、轨道头（来源羁绊、人数档位、dB 增益），顶部有占比条展示所有已激活音乐羁绊的权重份额。
  - 时间标尺按小节编号，播放头按 90/94 BPM 与真实音频时长同步循环；换层按当前拍点相位对齐。
  - **节拍脉冲**：`● 90/94 BPM` 脉冲指示随每拍闪烁；播放头顶部有拍点涟漪，整条音轨区随拍点轻微律动。
  - **主输出频谱**：`MASTER · SPECTRUM` 实时频谱（64 段对数频段 + 峰值保持），读取主输出 AnalyserNode 的真实频谱数据（FFT 2048）。
- **自由编排 / 操作**
  - 底部弈子库：搜索、按音乐羁绊筛选、点击加入（可重复，最多 10 个），点舞台两侧令牌移除，清空舞台。
  - 顶栏 `↻ 重新开始`（清空舞台、拍钟/播放头归零并重播 Base）、暂停/继续（空格）。
  - 顶栏 `S10 强音争霸 / S19 棱彩音乐` 一键切换棋组（同一页面带 `?set=19` 重新载入对应数据与音源）。
  - **无开场页**：打开即进入舞台；第一次点击任意位置或按任意键自动开启声音并播放 Base（顶栏也有 `🔊 开启声音` 按钮）。
- 旧的 75 首 OST 混音台（`index.html`、`启动混音台.bat`）代码也保留在本仓库，但原始音频同样未包含。

## 运行（Windows）

1. 安装 Python 3（或使用本机已有的真实 Python）。
2. 在仓库根目录执行一次音频下载（约 349 MB，会断点续传；可从 `data/xset90-assets.json` 与 `data/xset19-assets.json` 看到来源与大小）：
   ```powershell
   python tools/fetch_audio.py
   ```
   音频会放到 `library/stems/set10/xset90/` 与 `library/stems/set19/xset19/`。
3. 启动（任选其一）：
   - 双击 **`启动编曲台.bat`**（启动本地服务并打开 `http://127.0.0.1:8765/stage.html`）；
   - 或双击 **`打开混音舞台.lnk`**（如果仓库随附了快捷方式；调用 `tools/launch.ps1`，隐藏启动服务后打开浏览器；换了目录/机器请改用 bat 或手动命令）；
   - 或手动：
     ```powershell
     python serve.py 8765
     ```
     然后打开 `http://127.0.0.1:8765/stage.html`。
4. 页面必须通过 `http://127.0.0.1:8765` 访问，不能直接 `file://` 打开（浏览器会拦截音频 fetch）。

无 Python 时：`tools/serve.ps1` 是一个纯 PowerShell 的备选静态服务器，可由 `tools/launch.ps1` 兜底。
首次点击页面任意位置/按键即可开声。

## 目录

```
stage.html                 主页面：S10/S19 混音舞台
index.html 等              旧的 75 首 OST 混音台与历史备份（音频未包含）
data/                      set10-data.js / set19-data.js、CDragon 数据、xset 索引与音频下载清单
tools/                     fetch_audio.py（下载音频）、serve.ps1（PowerShell 服务器）、launch.ps1 / launch.vbs
library/                   仅保留 library.json / beats.json / waveforms.json 等元数据；音频目录由 fetch_audio.py 生成
screenshots/               开发过程截图
项目记录.md                详细的规则依据、验证记录、限制与变更日志
```

## 规则与近似说明（重要）

- S10：每个羁绊曲目三层（Top/Chords/Drums），最多 3 种风格同时混。官方专访说明“K/DA 这类更复杂的大羁绊会随激活程度（青铜/银/金/彩）提高自己在音乐中的占比”；但**没有公开逐档位的精确配比/平票规则**。本作使用：大羁绊选层权重倍率 `1.0 / 1.5 / 2.2 / 3.0`、音量倍率 `1.00 / 1.10 / 1.20 / 1.32`；其他羁绊仅按人数；每层取已激活提供者中权重最高者。以上是确定性近似，不是官方逐音还原。
- S10 `xset` 的分层命名 `main/secondary` 映射为 `Chords/Top` 为推断（依据 8-Bit 只有 Chords+Drums 反推）。
- **Base 让位原则（按官方）**：Base 是单独的主题曲（S10 `piano_late`、S19 `base_bottom`），只在本局**没有任何激活音乐羁绊**时播放；一旦有羁绊激活，Base 整体停止，不是“缺层填充”。某个层如果没有被已激活羁绊提供，就保持静音，不再由 Base 垫底。依据：LoL Wiki 对 S10 Base 的说明“It is activated if no trait is active”，以及粉丝混音器把 Base 标为 `No Traits Late` / `No Traits Planning` / `No Traits Combat`。
- **独奏 / 单个羁绊优先级（按官方）**：S10 官方专访：较小或单一羁绊（如戏命师烬）始终占据 3 层中的一层；S19 InvenGlobal：独奏艺人可在既有伴奏上加入 solo 或直接领奏，多个独奏单位会轮换。选层实现：1 人档（`breakpoints.length === 1`）及 S10 的戏命师 / 大触打击乐 / DJ娑娜获得 `+1000` 优先分，远高于任何乐队档位分（最高棱彩约 45）；但官方未公布数值算法，占比条仍是本页的权重可视化。
- **一怪乐团 / Composer**：官方 S19 概览——作曲家（马尔扎哈）集齐五种神秘乐器（每种稀有度各一件）并满足 60,000 伤害后解锁纳什男爵；InvenGlobal 采访确认独奏艺人可叠加/领奏。音源中只有 `baron_bottom`（原版）和 `baron_monsterband`（combat 专属层），没有按五件乐器拆分的逐层音轨，所以本页实现“未集齐锁定 → 集齐 + 伤害达标解锁 → 战斗态用 monsterband 层”，并如实标注不是逐件叠加五层。
- 循环窗口：S10 Late@90 取原曲第 22–62 小节（41 小节 / 109.33s）；S19 Act1 gold（备战与战斗两套同长）取第 33–80 小节（48 小节 / 122.55s），用于跳过各分轨 10–53 秒的前奏。
- 详细依据与测试记录见 [项目记录.md](项目记录.md)。

## 音源与数据来源

- 分层音频：GitHub 粉丝项目 [Filarh/tft-remix-stems](https://github.com/Filarh/tft-remix-stems) Release v1（由 TFT Remix app 下载的数据；粉丝项目、免费、非商用；Riot 资产）。`tools/fetch_audio.py` 仅下载本项目用到的 114 个文件（S10 31 + S19 83：备战/战斗各 41 + Baron monsterband 1），并在不重分发音频的前提下按需获取。
- S10 弈子/羁绊数据：CommunityDragon TFT **13.24** `zh_cn` / `en_us`（`https://raw.communitydragon.org/13.24/cdragon/tft/zh_cn.json`）。
- S19 羁绊/门槛/弈子名单：官方 S19「棱彩巡演」概览（繁体中文版，2026-11-17，[链接](https://teamfighttactics.leagueoflegends.com/zh-tw/news/media/tft-set-19-prismatic-tour-overview/)）人工整理为简体；S19 音频为 set19 `act1_prep_gold` 与 `act1_battle_gold` 两态各三层 + Base bottom，另加 Baron `monsterband` combat 层。
- 官方专访（规则口径）：网易《专访“云顶之弈”设计团队｜游戏音乐算是被他们玩明白了》(2024-02-01)。
- Base 播放条件：[LoL Wiki – Remix Rumble (Soundtrack)](https://wiki.leagueoflegends.com/en-us/Remix_Rumble_(Soundtrack))（“It is activated if no trait is active”）；“No Traits”标签参照 [OfficiallySp/tftmixer](https://github.com/OfficiallySp/tftmixer) 的 `sets.js`。
- S19 备战/战斗与独奏机制：[Inven Global – Music Changes with Your Board: TFT Set 19 'Prismatic Tour'](https://www.invenglobal.com/articles/28609/music-changes-with-your-board-tft-set-19-prismatic-tour)。

## 已知限制

- 非完整 TFT：没有商店/金币/等级/天选/战斗伤害/装备/强化符文/海克斯等（按讨论暂时隐藏）。
- S19 为预览：16 个音乐羁绊 / 48 个精选弈子、备战与战斗均为 Act1 Gold、无 bronze/silver 档文件、Base 仅 bottom、未实装完整羁绊与 94 弈子/Early/Act2。作曲家→纳什男爵解锁已实装，但音源只有原版 bottom 与 monsterband 两个版本，**无法还原逐件乐器叠加的五层变化**；monsterband 只有 combat 文件，备战态仍播放原版 bottom。
- 未实装 Early 版（S10 140 BPM / S19 其他 act）。
- Headless 环境静音测试，实际听感与混音平衡仍需戴耳机确认。

## 许可与声明

本项目代码仅用于学习/个人非商业用途。TFT、云顶之弈、Riot Games 及相关音乐、角色、商标均归 Riot Games 所有；本项目与 Riot Games 无关联、未获其背书。仓库不包含音乐/音频资产；如权利方要求，请勿再分发通过脚本下载的音频。
