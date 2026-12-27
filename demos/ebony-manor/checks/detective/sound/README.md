# 侦探模式的声音

[Soundscape](../../../game/detective/sound/soundscape.gd) 从公开投影读取地点、照明、章节和当前台词。声音层不持有写入案件的接口。进入侦探模式时按需创建音轨，退出时停止朗读、现场声和配乐。侦探模式使用独立的混音总线，音量、静音、音乐和配音电平沿用游戏设置。

## 声源

- [《雪线之北》](../../../game/detective/sound/score.json) 保留《九点钟声》原作的八章室内乐与四段尾声。每小节记录和弦、主旋律、复调与奏法，时值单位是八分音符。[演奏层](../../../game/detective/sound/chamber.gd) 在本机选择声部、休止与伴奏密度。尾声只在结局已对玩家可见时出现。第四章被截断的旋律在特定尾声里完成。
- [乐器采样库](../../../game/detective/sound/instruments.bin) 为本项目新合成的 39 段单声道 PCM。钢琴使用略有失谐的同音弦、泛音延展与制音器，弓弦声部独立起弓。钟体各阶模态有不同的阻尼。其余短声源由滤波噪声和接触谐振合成。[生成脚本](bank.py) 仅需 Python 和 NumPy，不下载样本，不读取玩家存档。游戏运行无需调用脚本。
- 庄园的风雪、壁炉、钟表、发电机、脚步和开门复用第一阶段 [audio](../../../game/audio/) 的录音与空间材质。琴键只在实际敲下时按[同一张时序表](../../../game/detective/sound/piano_cues.gd)发声。灯亮、悬手和翻谱不会触发琴音。九响仅在同一案卷的连续行动跨过九点时触发。回看、载入和回到当前步骤不补播。
- 朗读由玩家主动打开。[本机朗读](../../../game/detective/sound/narrator.gd) 只选择已安装的微软中文语音包。没有相应音色或运行于静音测试环境时保留字幕。角色音高与语速会略有区别，音色数量取决于电脑实际安装的语音包。剧情放映的中英文配音仍使用原轨。

## 复核

在游戏项目目录运行以下命令。将 $env:GODOT 指向 Godot 4.5.1 控制台版本，先为测试进程指定独立的 APPDATA 和 LOCALAPPDATA。两项引擎检查仅允许 Dummy 声卡，不连接外部服务。

~~~powershell
python checks/detective/sound/bank.py
& $env:GODOT --path game --headless --audio-driver Dummy --script "$PWD/checks/detective/sound/native.gd"
& $env:GODOT --path game --headless --audio-driver Dummy --script "$PWD/checks/detective/sound/contacts.gd"
~~~

第一项核对乐器文件的采样率、音高、包络和幅度。第二项在内存采集混音，检查相机转向时的声像交换、静音、叠加暂停、钟声、各乐章的时值和切换模式后的总线回收。最后一项加载大厅与钢琴家手套，分别按 24 与 60 帧推进，核对琴键压下、接触通知及采样播放的帧次。自动检查不评判听感。

只有修改音色后才需要执行 Python 脚本的 --build 选项，重写乐器采样库并立即检查。
