extends RefCounted
## Editorial alternatives for the fixed screening. No simulated event IDs,
## rule receipts, frequencies or write operations belong on these paths.
## A,B rejoin the film; C,F split off from A,B. D,E branch later on.
const PLATES=[
	[25,42,45,25,17],[51,67,90,69,56],[98,112,138,118,109],[155,174,181,176,164],
	[204,226,249,232,213],[257,285,302,290,295],[310,331,346,337,313],[354,409,413,413,398]
]
const ROUTES=[
[
["先看琴谱|请艾琳再弹一遍","Read the score|Ask for an encore"],
["追问医生|核对到场时刻","Ask the doctor|Check arrival time"],
["比对笔迹|翻查旧信|辨认留字|转查父亲的来信","Compare scripts|Read old letters|Identify the hand|Follow the letter"],
["留在书房|守住门口|等候复检|暂缓送茶重演","Stay in the study|Guard the door|Wait for a review|Delay the tea test"],
["请科尔单独陈述|让他画出站位|转查大厅目击者","Question Cole|Sketch positions|Seek witnesses"],
["不公开邀请信|独自试钥匙|追查钥匙的来历","Hide the letter|Try the key|Trace the key"]
],
[
["先称托盘|请管家示范","Weigh the tray|Recreate the knock"],
["先听门外回声|检查门缝","Test the echo|Check the gap"],
["换一套茶具|比较重量|发现手势不同|送茶重演失准","Change the cups|Compare weights|Different grip|Inexact rehearsal"],
["封住门缝|再次叩门|声音变闷|走廊声响成疑","Seal the gap|Knock again|A duller sound|Question the echo"],
["搜寻另一枚镇纸|逐屋核对|追查缺失的铜器","Seek its twin|Search the rooms|Hunt the weight"],
["询问担架路线|核对到场记录|重查时间窗口","Trace the stretcher|Check the log|Reopen the timeline"]
],
[
["检查封蜡|找人辨认封套","Check the wax|Identify the sleeve"],
["沿篱笆找脚印|请园丁带路","Look for tracks|Follow the gardener"],
["保密编号|逐个询问|核对谁知情|追查封套经手人","Hide the number|Ask separately|Check who knew|Trace the sleeve"],
["不惊动院中人|原地等候|雪盖住足迹|室外线索中断","Stay out of sight|Wait outside|Snow hides tracks|Trail goes cold"],
["封存书衣|暂缓对质|先查印刷厂","File the jacket|Delay the interview|Visit the printer"],
["借阅交接册|重查归还手续|追索遗失蜡盘","Borrow the log|Check the returns|Trace the disc"]
],
[
["先检查唱机|确认动力来源","Inspect the player|Check the drive"],
["点起提灯|沿楼梯找声源","Light a lamp|Follow the sound"],
["预先补充燃料|发电机持续运转|楼梯间灯光未灭|谈话未被黑暗打断","Refuel early|Keep power on|Stairs stay lit|Talk continues"],
["叫来证人|敲门惊动屋内|唱片提前停转|错过重复的半句","Call a witness|Knock at the door|Playback stops|Miss the repeat"],
["跳过计时|直接播放人声|无法核对时间差","Skip timing|Play the voice|Timing unresolved"],
["不交出原盘|单独保管|无法当场比对","Keep the original|Hold it back|No comparison"]
],
[
["检查封口|询问保管人","Check the seal|Ask the custodian"],
["另找同行者|两人提箱","Seek company|Carry it together"],
["换用空封套|另藏诱饵|分开运送|封套留在餐厅","Switch sleeves|Hide the decoy|Separate the two|Sleeve left behind"],
["约好交接暗号|派人守楼梯|有人目击来客|大厅多一位证人","Agree on a signal|Guard the stairs|A visitor is seen|One more witness"],
["立刻呼救|封锁大厅|提前检查出口","Call for help|Seal the hall|Inspect exits early"],
["暂不搜箱|先查看伤情|推迟清点失物","Leave the case|Treat the injury|Delay the search"]
],
[
["借来干布|查看袖口内侧","Fetch a cloth|Check the lining"],
["核对温室钥匙|请园丁作证","Check the key|Ask the gardener"],
["洗去污痕|晾干外套|失去样本|无法比较煤灰","Wash the stain|Dry the coat|Sample lost|No soot to compare"],
["寻找备用钥匙|逐间核对|发现多人能进入|温室证词仍存疑","Find a spare key|Check each room|Shared access|Alibi uncertain"],
["保存地板蜡|复查后门|还原煤道路线","Save the wax|Check the back door|Trace the passage"],
["先询问花期|查看搬运记录|转查花盆去向","Ask about flowers|Check the move|Follow the pots"]
],
[
["请医生作证|补全往事","Ask the doctor|Fill in the past"],
["查找另一半|核对签名","Find the other half|Check signatures"],
["暂时隐瞒字据|只问诊金|拒谈旧事|期限未能公开","Hold back the deed|Ask about fees|Silence follows|Term stays secret"],
["先通知当事人|对方拒交原件|只剩转述|两半字据未合","Warn the parties|Original withheld|Only hearsay|Deed stays split"],
["只试单只茶杯|省略对照|杯声证据不足","Test one cup|Skip comparison|Inconclusive sound"],
["请管家离场|换人辨声|缺少原听者确认","Dismiss Martin|Another listener|No confirmation"]
],
[
["不念最后一行|等待回应","Stop reading|Wait for a reply"],
["先问尺寸|核对纸张","Ask the size|Check the paper"],
["遵守停读约定|收回信纸|科尔不再作答|试探止于沉默","Keep the promise|Fold the letter|Cole falls silent|The test stalls"],
["提前展示纸鲸|旁人看到缺角|秘密已公开|无法独证拆封","Reveal the whale|Everyone sees it|Secret disclosed|Seal unproven"],
["请哈特守门|提前落闩|出逃之路受阻","Post Hart on guard|Bolt the gate|Escape blocked"],
["先护送证人|延迟送稿|署名暂缓刊登","Escort a witness|Delay dispatch|Byline postponed"]
]]

