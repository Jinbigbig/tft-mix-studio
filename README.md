# TFT 混音舞台 · TFT Mix Studio

云顶之弈 S10「强音争霸」与 S19「棱彩音乐盛典」的音乐玩法原型：自由选择真实弈子摆上舞台，他们的音乐羁绊实时改写 **Top 主旋律 / Chords 和声 / Drums(Bottom) 鼓点·低音** 多轨混音；中间是带时间标尺、真实波形、播放头、轨道头与 dB 读数的专业四轨音频时间线。

> 非官方粉丝项目，与 Riot Games 无关。**本仓库不包含任何 Riot/TFT 音频文件**（版权归 Riot Games 所有）；音频通过 `tools/fetch_audio.py` 从公开的粉丝提取仓库下载，仅供个人、非商业学习使用。

![S10：模拟器比例商店大卡、两侧单列竖排、140 BPM Early 与调音台](screenshots/stage/v16-s10-1440.png)

![S19：两侧各 5 张单列竖排大卡，与下方弈子库同尺寸（1440×900 全页）](screenshots/stage/v16-s19-1440.png)

![S19：1920 宽屏下两侧单列竖排，卡片 162×130（全页）](screenshots/stage/v16-s19-1920.png)

![S19：顶部「音乐羁绊 N ›」打开的羁绊/作曲家抽屉](screenshots/stage/v16-drawer-s19-1440.png)

## 功能

- **播放器、时间线与调音台（V6–V7）**
  - **左上角三键播放器**：`停止`（停止播放并回到开头，<b>不清空舞台</b>）、`播放`（开始 / 暂停 / 继续，空格键同效）、`录音`（录制当前循环段落，按钮变为「结束」）。底部「清空舞台」仍单独负责清空弈子。
  - **时间线自由选位**：在中间波形区域**点击或按住拖动**即可跳转到任意位置播放；拖动期间显示预览播放头，松手后音频从该位置继续。聚焦时间线后可用 `←` / `→` 跳 2 秒、`Shift + ←/→` 跳 10 秒。
  - **录音导出**：按 `录音` 从当前位置开始录制当前循环段落，录满一个循环（S10 约 70.3/109.3 秒，S19 约 58.7 秒）自动停止，也可再次点击「结束」提前停止；完成后在浏览器内转换为 **WAV（16-bit PCM）**，显示「下载 WAV」并自动下载（自动化环境仅显示下载链接）。录音包含当前实际混音与主输出后的频谱/压缩器信号，因此会反映调音台的静音、独奏、推子与总音量。
  - **规则卡移出界面**：左侧不再显示规则文字；点击右上角 **「使用说明」** 可查看播放、选位、录音、阶段/档位、作曲家和规则的完整汇总，仓库也提供 [使用说明.md](使用说明.md)。
  - **Apple 风格重构**：按 GitHub 上的 [dickwu/apple-design-skill](https://github.com/dickwu/apple-design-skill) 的 HIG Web Build 规范重构：系统字体、语义色（浅色/深色自动）、260px 侧栏 + 顶部工具栏、44px 点击区域、分段控件、工具栏材质；音频台保留为深色媒体表面（内容层不使用 Liquid Glass）。
  - **通道调音台（V7）**：Top / Chords / Drums / Base 四条通道各有 **M**（静音）、**S**（独奏）、0–150% 推子（默认 0 dB）与实时电平表；右侧 **MASTER** 为总音量，**复位**清除静音/独奏并把推子归零。独奏任意通道后只有被独奏且未静音的通道发声；Base 让位时该通道自动变暗。推子只微调当前算法给出的增益，不改变羁绊占层与占比。
- **S10 强音争霸**（Early 140 BPM / Late 90 BPM，阶段切换）
  - 页面默认停在 **阶段 1–3（Early 原速，140 BPM）**。
  - 60 个真实弈子形态、29 个羁绊（15 个音乐羁绊 + 14 个其他），来自 CommunityDragon TFT 13.24。
  - **对局阶段改变音乐**：音轨台标题旁有 **`阶段 1–3` / `阶段 4+`** 开关。阶段 1–3 使用官方 **Early Game** 原速版本（xset @140，140 BPM）；阶段 4+ 使用 **Late Game** 原速版本（xset @90，90 BPM）。同一个羁绊在两阶段是不同编曲（例如 K/DA Early 与 Late）；切换阶段时所有轨一起换版本并重新对齐拍点。Base 也分 Early（Follow the Music）与 Late（Plan for the Moments）。**注意**：此前使用的 `@94` Early 是粉丝工具为跨季对齐而生成的降速版，现已改回 140 BPM 原速。
  - 未激活任何音乐羁绊时播放 **Base**：阶段 1–3 为 Follow the Music，阶段 4+ 为 Plan for the Moments；一旦有音乐羁绊激活，Base 整体让位，只有被羁绊提供的层发声，未被提供的层保持静音。
  - **大羁绊按官方激活档位提高占比**：K/DA、心之钢、五杀摇滚（3/5/7/10）与真实伤害（2/4/6/9）对应青铜/白银/黄金/棱彩，权重与音量随档位提升；其他羁绊只按人数参与，不按档位额外加权。
  - 独特羁绊优先：戏命师（烬）→ Top；大触打击乐（俄洛伊）、DJ娑娜 → Drums。官方口径：较小或单一羁绊（如烬）始终占据 3 层中的一层，因此 1 人档 / 单人羁绊在选层时获得远高于乐队档位的优先分。
- **S19 棱彩音乐（预览）**（94 BPM，Act1/Act2 · 备战/战斗 · 多档位 · 作曲家解锁）
  - 页面默认停在 **阶段 1–3（Act1）· 备战（prep）**。
  - **16 个音乐羁绊、48 个精选弈子**：多人羁绊 7 个（高能流行、K/DA、心之钢、五杀摇滚、真实伤害、国风、电子舞曲）+ 单独弈子羁绊 9 个（8比特·厄运小姐、哥特·婕莉、探戈·崔斯特、迪斯科·努努和威朗普、制作人·娑娜、乡村音乐·阿利斯塔、情绪摇滚·阿木木、一怪乐团·纳什男爵、合成电音·盖伦）。
  - **对局阶段改变音乐**：`阶段 1–3` 对应 S19 的 **Act1** 音轨，`阶段 4+` 对应 **Act2** 音轨（按 4 阶段分界模拟，官方资源按 Act1/Act2 命名）。同一条羁绊（如 K/DA）在 Act1/Act2 使用不同音频版本；Act2 的音轨更短，整体循环窗口为 23 小节 / 58.72 秒，确保各版本身处同一拍点。
  - **上阵人数/档位改变音乐**：高能流行、K/DA、心之钢、五杀摇滚、真实伤害、国风等多档羁绊会按当前羁绊档位（青铜/白银/黄金/棱彩）选用官方 **Bronze / Silver / Gold** 音频版本（例如 K/DA 3★→Bronze、5★→Silver、7★+→Gold；高能流行 2 人→Bronze、3 人+→Gold）。Act2 没有 Bronze 文件，阶段 4+ 的青铜档使用 Silver 版本。单档/独奏羁绊保持 Gold 完整版（8比特、哥特、探戈、迪斯科、制作人、乡村音乐、情绪摇滚、一怪乐团、合成电音、电子舞曲）。
  - **备战 / 战斗双态切换**（音轨台标题旁的分段按钮，仅 S19）：备战使用较平静的 prep 分层，战斗使用能量更高的 battle 分层（Baron 解锁后的战斗态使用 monsterband combat）；阶段、备战/战斗、档位会共同决定最终文件。S10 没有独立的 prep/battle 分轨，因此不显示该开关。
  - **作曲家 → 一怪乐团解锁**（S19 左栏面板）：马尔扎哈收集全部 5 件神秘乐器（五种稀有度各一件）并累计造成 60,000 伤害后，纳什男爵才会解锁；未解锁时弈子库的纳什男爵卡片锁定。解锁后可加入舞台，一怪乐团**战斗态**改用专属 `baron_monsterband_act1_combat_gold_a`（Act1）或 `..._act2_combat_gold_a`（Act2）；**备战态**仍用原版 bottom（`baron_bottom_*_prep_gold_a` / Act2 版）。重置会清空乐器/伤害进度并让在阵男爵下场。
  - 三层为 Top / Chord / Bottom（映射到同一套混音引擎）；数据来自官方 S19 概览（2026-11-17）。单独弈子羁绊（1 人档）优先占住自己提供的层；其中乡村音乐/情绪摇滚只提供和声层、一怪乐团提供低音层（解锁后战斗态为专属 monsterband 层）、合成电音只提供主旋律层，其余层保持静音。
  - **独奏 / 单个羁绊高于青铜乐队（官方口径）**：S10 官方专访说“较小或者单一羁绊，比如戏命师‘烬’上场时，始终会占据 3 层音乐中的一层”；S19 官方媒体采访（InvenGlobal，2026-11-15）说独奏艺人可以在既有伴奏上加入 solo 或直接领奏、多个独奏单位会轮换。因此本页对 1 人档独奏羁绊加 `+1000` 优先分，一怪乐团（1 人档）不会输给青铜 K/DA 等乐队。官方没有公布具体数值倍率，分值是本页的确定性实现。
  - **K/DA 总星级**：K/DA 羁绊档位按场上 K/DA 弈子的总星级求和，不是按人数；点 K/DA 大卡右上角 `★` 可在 1★→2★→3★ 循环，跨过 3/5/7/10/13/15 星门槛会切换档位与音轨。其他羁绊仍按弈子数量计算。
  - **上阵不同人**：官方分轨资源只有按羁绊/档位/阶段拆分的音频，没有按单个英雄命名的专属音轨；不同弈子通过激活不同音乐羁绊、人数、K/DA 总星级改变音乐。同一个多档羁绊换人但人数/总星级相同，听到的版本不变；跨档才会换音轨。S10 同理：不同弈子通过激活不同羁绊/独特羁绊改变音乐，S10 资源没有按单个英雄拆分的音轨。
  - 属于预览：已装 Act1/Act2、备战/战斗、多档乐队的 Bronze/Silver/Gold 变体，阶段与档位对所有相关层同步生效；未实装完整 94 弈子、其余音乐羁绊、除作曲家外的解锁任务等，详见页面帮助。
  - **S19 Act2 仍是 94 BPM / 23 小节的统一近似窗口**（为了让各档位变体同拍点）；官方/粉丝数据的 Act2 原速为 124 BPM，后续若要更贴近原版需要按 124 BPM 重算窗口与循环点（当前未改）。
- **多轨音频时间线**
  - 四轨：Top、Chords、Drums（S19 显示为 Bottom）、Base。
  - 每条轨显示当前所选羁绊/Base 的**真实分轨波形**（离线峰值）、轨道头（来源羁绊、人数档位、dB 增益），顶部有占比条展示所有已激活音乐羁绊的权重份额。
  - 时间标尺按小节编号，播放头按 90/94/140 BPM 与真实音频时长同步循环；换层按当前拍点相位对齐。
  - **起始位置与拖动**：时间线即播放进度控制；轨道头显示当前阶段/档位版本（如 `白银版·Act2`）。
  - **节拍点闪烁**：顶部 `● BPM` 指示点与右上角拍点圆点随每拍闪烁；音轨区、播放头与波形不再随节拍泛光或律动。
  - **主输出频谱**：`MASTER · SPECTRUM` 实时频谱（64 段对数频段 + 峰值保持），读取主输出 AnalyserNode 的真实频谱数据（FFT 2048）。
- **自由编排 / 操作**
  - 底部弈子库：搜索、按音乐羁绊筛选、点击加入（可重复，最多 10 个），点音轨两侧大卡移除，清空舞台。
  - **模拟器同款商店大卡（V7.3）**：按 MaomiTFT S19 模拟器实测比例改为 **162:130**（1440 窗口下 136×109、1920 下 162×130、1366 下 109×87）：上方 **79% 为原画**、下方 21% 为费用色名称条，另有音乐羁绊标签与费用。原画遮罩也改为模拟器同款（仅左侧横向渐隐、无底部压暗）。底部弈子库与音轨左右两侧共用同一尺寸；**两侧每边 5 张单列竖排**，点击卡片移除；S19 K/DA 卡片右上角 `★` 切换星级。全部 108 个弈子（S10 60 + S19 48）使用 320×201 本地原画。1–5 费的边框与名称条精确取自模拟器 `COST_HEX / COST_NB`，7 费（纳什男爵、娑娜）为棱彩彩虹边框与名称条。
  - **羁绊 / 作曲家抽屉**：桌面宽屏（≥1281px）下左侧 260px 侧栏收进 **顶部「音乐羁绊 N ›」按钮**呼出的 320px 抽屉；S19 抽屉内包含作曲家·马尔扎哈面板。点 ×、遮罩或 Esc 关闭。≤1280px 时面板直接排在音频台上方。
  - 左上角播放器的停止 / 播放 / 暂停 / 录音；空格键播放或暂停；时间线点击/拖动选位。
  - 顶栏 `S10 强音争霸 / S19 棱彩音乐` 一键切换棋组（同一页面带 `?set=19` 重新载入对应数据与音源）。
  - **无开场页**：打开即进入舞台；点击播放或第一次与舞台区域交互时自动开启声音并播放 Base。
- 旧的 75 首 OST 混音台（`index.html`、`启动混音台.bat`）代码也保留在本仓库，但原始音频同样未包含。

## 运行（Windows）

1. 安装 Python 3（或使用本机已有的真实 Python）。
2. 在仓库根目录执行一次音频下载（约 709 MB，会断点续传；清单在 `data/xset90-assets.json`、`data/xset10-early-assets.json`、`data/xset19-assets.json`）：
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
首次点击页面任意位置/按键即可开声。GitHub 直连较慢时，`fetch_audio.py` 会在两次直连失败后自动尝试镜像，也可用环境变量 `TFT_STEM_MIRRORS` 自定义镜像列表（设为空字符串可强制直连）。

## 目录

```
stage.html                 主页面：S10/S19 混音舞台
stage.v5.4-backup.html     V5.4 历史版本备份页（Apple 重构前的页面）
archive/v5.4/              V5.4 页面 + 数据 + 文档快照（历史归档）
使用说明.md                播放、选位、录音、阶段/档位、作曲家与规则汇总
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
- **阶段 / 档位 / 星级的官方依据**：S10 官方原声和 xset 将每个羁绊分为 Early Game / Late Game 两套；本页按用户指出的“4 阶段”分界模拟（1–3 用 Early，4+ 用 Late）。S19 官方媒体采访（InvenGlobal，2026-11-15）说“as traits reach key breakpoints—such as climbing from Bronze to Silver—the associated genre evolves into a richer, more intense version”，并区分备战/战斗；音频资源按 Act1/Act2 命名。官方 S19 概览写明 K/DA 按总星级计算并随星级发布新歌。官方未公开具体的阶段切换秒数/每档映射细节，本页的 Act1=1–3、Act2=4+ 与档位→文件映射是按用户提示与音频资源结构实现的 UI 模拟。
- 循环窗口：S10 Early@140 与 Late@90 都取第 22–62 小节（41 小节；Early 70.29s / Late 109.33s），使用各自原生 BPM；S19 全部 Act/档位变体统一取前 23 小节（58.72s，BPM 94），因为 Act1 Bronze/Silver/Gold 与 Act2 Gold 的文件长度不同（82.98s / 185.11s / 205.54s / 62.94s），统一短窗口保证任意组合同步。
- 详细依据与测试记录见 [项目记录.md](项目记录.md)。

## 音源与数据来源

- 分层音频：GitHub 粉丝项目 [Filarh/tft-remix-stems](https://github.com/Filarh/tft-remix-stems) Release v1（由 TFT Remix app 下载的数据；粉丝项目、免费、非商用；Riot 资产）。`tools/fetch_audio.py` 仅下载本项目用到的 **321** 个文件（S10 61 = Late@90 31 + Early@140 原速 30；S19 260 = Act1/Act2 × 多档位 + Baron monsterband），共约 709 MB，在不重分发音频的前提下按需获取。
- **140 BPM 原速的依据**：TFT Remix 应用内嵌的分析表显示 S10 early 的 `src_bpm=140`，`@94` 条目是 `dst_bpm=94` 的变速版本（`ratio=0.671429`）；其发布包同时提供 `.140.ogg`、`.124.ogg`、`.94.ogg` 三套。本项目改用 `.140.ogg` 原速文件，而不再使用 `.94.ogg` 降速版（详见 `项目记录.md`）。
- **弈子封面（模拟器 79% 画幅）**：`assets/covers/s10/*.webp`（60 张，S10）来自 CommunityDragon 13.24 TFT 原画（512×512 源，上下裁切保留左右全宽，输出 320×201 WebP）；`assets/covers/s19/*.webp`（48 张，S19）来自 [MaomiTFT S19 模拟器](https://maomitft.com/index.html#rolldown) 的 `tf_splashes`，从 800×474 原图居中裁成 320×201。两侧与弈子库共用同一套图片。1–5 费边框/名称条颜色取自模拟器实测值（`#7d8999/#24b86a/#2e8ce8/#c64ce0/#e8b326` 与对应名称条底色），7 费使用棱彩渐变；费用数字来自 S10 CDragon 与 MaomiTFT S19 数据。Riot 资产，粉丝非商用示例。
- S10 弈子/羁绊数据：CommunityDragon TFT **13.24** `zh_cn` / `en_us`（`https://raw.communitydragon.org/13.24/cdragon/tft/zh_cn.json`）。
- S19 羁绊/门槛/弈子名单：官方 S19「棱彩巡演」概览（繁体中文版，2026-11-17，[链接](https://teamfighttactics.leagueoflegends.com/zh-tw/news/media/tft-set-19-prismatic-tour-overview/)）人工整理为简体；S19 音频为 set19 Act1/Act2 × Bronze/Silver/Gold × 备战/战斗分层 + Base bottom + Baron `monsterband` combat；K/DA 总星级来自官方专访《音浪背后》（2026-12-10）与 InvenGlobal 采访。
- 官方专访（规则口径）：网易《专访“云顶之弈”设计团队｜游戏音乐算是被他们玩明白了》(2024-02-01)。
- Base 播放条件：[LoL Wiki – Remix Rumble (Soundtrack)](https://wiki.leagueoflegends.com/en-us/Remix_Rumble_(Soundtrack))（“It is activated if no trait is active”）；“No Traits”标签参照 [OfficiallySp/tftmixer](https://github.com/OfficiallySp/tftmixer) 的 `sets.js`。
- S19 备战/战斗与独奏机制：[Inven Global – Music Changes with Your Board: TFT Set 19 'Prismatic Tour'](https://www.invenglobal.com/articles/28609/music-changes-with-your-board-tft-set-19-prismatic-tour)。

## 界面设计：Apple Design Skill

- 本次 V6 的界面重构使用 GitHub 上的 [dickwu/apple-design-skill](https://github.com/dickwu/apple-design-skill)（Apple HIG Web Build track；其 `SKILL.md`、`references/tokens.md`、`assets/apple-style.css`）。
- 采用的规范：
  - **系统字体与字阶**：使用 `-apple-system, BlinkMacSystemFont, "SF Pro Text", "Segoe UI", ...` 系统字体栈与 `typography.md › Using system fonts`；标题/正文/脚注按 skill 的 rem 字阶。
  - **语义色与浅/深色自动**：按 `color.md` / `dark-mode.md` 使用 `--label`、`--label-2`、`--bg-cell`、`--bg-grouped`、`--accent-fill` 等 token，跟随 `prefers-color-scheme`，不提供应用内主题开关。
  - **布局**：宽屏（≥1281px）使用顶部工具栏 + 全宽内容区（`layout.md › Visual hierarchy`、web-build.md 的 macOS-like 宽屏布局）；左侧羁绊/作曲家面板改为 320px 侧抽屉（由顶部「音乐羁绊 N ›」按钮打开）。音轨两侧为与弈子库同尺寸的单列竖排大卡；页面可按需纵向滚动，保证各尺寸下卡面都达到模拟器大小而不被压扁。≤1280px 保持同样的单列侧卡与面板上置布局。
  - **按钮**：左上角停止/播放/录音三键均为至少 44×44px 的点击区域，带按下缩放/透明度反馈（`buttons.md › Best practices`、`Style`）；每屏最多两个 prominent 按钮（播放蓝色、录音红色，停止为中性）。
  - **分段控件**：S10/S19 切换、阶段、备战/战斗采用 segmented control（web-build.md Components）；选中态用中性/白色或深灰底，不再用霓虹渐变。
  - **材质**：只有顶部工具栏使用带回退的半透明材质（`materials.md › Liquid Glass`：工具/导航层，且 `prefers-reduced-transparency` 退回实色）；内容卡片用普通 `--bg-cell`，音频台是刻意保留的深色媒体表面，不在正文内容上使用玻璃材质。
  - **动效**：0.15s 按压反馈、0.35s 过渡，并支持 `prefers-reduced-motion`。
  - **可访问性**：关键文字对比度按 4.5:1 检查（`accessibility.md › Vision`）；实测最小 4.55:1（白字 `#de332a` 录音按钮），其余关键配对 4.59–13.24:1（`tokens.md` / 自算）。
  - 不使用 Apple 商标；不使用外部字体或图标字体；弈子卡面是本地存放的 Riot 原画裁切图（见上），其余视觉仍用系统字体、emoji 与 Canvas。

## 版本归档

- 重构前的 V5.4 页面备份为根目录 [`stage.v5.4-backup.html`](stage.v5.4-backup.html)；完整的数据/文档快照在 [`archive/v5.4/`](archive/v5.4/)。
- 对应 Git 标签：`v5.4`（指向 V5.4 的提交）。V6 的修改单独提交在 `main`。
- V6 提交：`a997506`，对应标签 `v6.0`；V5.4 与 V6.0 两个标签均已推送。
- V7 提交：`e37de47`（140 BPM 原速 Early + 通道调音台 + 封面示例），对应标签 `v7.0`；已推送。
- V7.1 提交：`6bb1f0a`（1:1 商店大卡、音轨两侧大卡、108 张本地封面、比例/响应式调整），对应标签 `v7.1`；已推送。
- V7.2 提交：`b557490`（79% 画幅原画、桌面羁绊抽屉、两侧大卡横排），对应标签 `v7.2`；已推送。
- V7.3 提交：`8ca07ff`（模拟器实测 162:130 卡面、1–5 费精确配色与原画遮罩、7 费棱彩、两侧改回单列竖排并与弈子库同尺寸、封面重裁 320×201），对应标签 `v7.3`；已推送。

## 已知限制

- 非完整 TFT：没有商店/金币/等级/天选/战斗伤害/装备/强化符文/海克斯等（按讨论暂时隐藏）。
- S19 为预览：16 个音乐羁绊 / 48 个精选弈子；Act1/Act2、备战/战斗、多档乐队 Bronze/Silver/Gold 已实装；单档/独奏羁绊保持 Gold，Act2 无 Bronze 用 Silver 模拟。官方音源没有按单个英雄拆分的音轨；K/DA 的 10 首歌曲只以 Bronze/Silver/Gold 档位音轨近似，未逐首还原。作曲家→纳什男爵解锁已实装，但音源只有原版 bottom 与 monsterband 两个版本，**无法还原逐件乐器叠加的五层变化**。
- S19 未实装其他 Act/完整档位组合与原声逐一映射，且 Act2 目前仍按 94 BPM / 23 小节统一近似（非 124 BPM 原速）；阶段切换阈值（4 阶段）与档位映射为本页模拟，非官方公开数值。
- **音轨两侧大卡**：每边 5 张单列竖排，与下方弈子库完全同尺寸（1440×900 下 136×109、1920 下 162×130、1366 下 109×87；≤1280px 为 104px）。单列 5 张加底部弈子库会超过常规视口高度，因此 1440/1366/1920 下都需要纵向滚动页面查看全部内容；这是为了保持模拟器尺寸而不压缩卡面。卡面只显示音乐羁绊、名称、费用，不显示职业/技能/装备。
- **录音**：依赖浏览器 MediaRecorder（Edge/Chrome 实测 webm/opus → 浏览器内转 WAV）；Firefox/Safari 的格式支持不同，转换失败时会退回原始录音格式并显示对应扩展名。一次录音最多录一个当前循环（可提前点「结束」），导出为 16-bit PCM WAV；自动下载可能被浏览器权限拦截，此时点击「下载 WAV」即可。录音是当前实际混音输出的采集，不是离线逐轨重渲染。
- **播放器**：停止只停止播放并把播放头归零，不清空舞台；「清空舞台」是单独按钮。时间线拖动与阶段切换在 Headless 测试中验证，实际听感仍建议戴耳机确认。
- 备份页 `stage.v5.4-backup.html` 与当前数据共用同级 `data/` 文件；如需完整旧版运行环境，请使用 Git 标签 `v5.4` 或 `archive/v5.4` 快照。

## 许可与声明

本项目代码仅用于学习/个人非商业用途。TFT、云顶之弈、Riot Games 及相关音乐、角色、商标均归 Riot Games 所有；本项目与 Riot Games 无关联、未获其背书。仓库不包含音乐/音频资产；如权利方要求，请勿再分发通过脚本下载的音频。
