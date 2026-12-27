extends RefCounted
## Each row points to a spoken line in the locked cut. The two paths are
## editorial associations, never alternative outcomes or inferred game rules.
const CHAPTERS = [
	[
		[2,"第二遍错音","A wrong note, twice"],
		[12,"门后传来人声","Behind the door"],
		[17,"管家转告死讯","The doctor's news"],
		[18,"七点零七分","At 7:07"],
		[25,"信上的邀请","The invitation"],
		[20,"管家没见开门","No one saw him"],
		[42,"借火的两分钟","Two minutes together"],
		[45,"重走送茶的路","Retrace the tea round"]
	],
	[
		[47,"留下的两只杯子","Two cups remain"],
		[51,"门内两声轻响","Two faint chimes"],
		[65,"地毯上的铜屑","Brass on the rug"],
		[56,"鞋跟叩门","A knock by heel"],
		[67,"少了一枚镇纸","A missing weight"],
		[69,"七点半才到场","Arrival at 7:30"],
		[81,"袖中的签名","A hidden signature"],
		[90,"重复的半句话","A phrase repeats"]
	],
	[
		[98,"十三号空封套","Sleeve number 13"],
		[100,"书房深夜亮灯","A light at night"],
		[117,"薇拉口述成书","Vera dictated it"],
		[109,"篱笆下的包裹","Under the hedge"],
		[118,"交班时只有十二张","Twelve discs on file"],
		[112,"书封裹住镇纸","A book jacket"],
		[130,"科尔补的半句","Half a line"],
		[138,"七点离开的说法","Cole's account"]
	],
	[
		[146,"费恩提到唱片","Fenn's record"],
		[155,"燃料耗尽，灯灭","Fuel runs out"],
		[170,"原盘与试压片","Two pressings"],
		[160,"发条仍能驱动","Wound by hand"],
		[174,"落针后三分钟","Three minutes"],
		[164,"停电后仍有声音","A voice in the dark"],
		[176,"门后原话重现","The voice returns"],
		[181,"那也可能是试音","A possible sound test"]
	],
	[
		[204,"封蜡完好","An intact seal"],
		[213,"商人携封套回房","Fenn retires"],
		[222,"罗伊提箱穿过大厅","The case in the hall"],
		[244,"敲门无人回应","No answer"],
		[226,"露西发现罗伊","Lucy finds Roy"],
		[246,"卧房的钟停了","A stopped clock"],
		[232,"箱子被翻空","An empty case"],
		[249,"红封套不见了","The sleeve is gone"]
	],
	[
		[257,"湿透的袖口","A dripping sleeve"],
		[260,"温室过夜的说法","The glasshouse"],
		[266,"雪地脚印的起点","Where prints begin"],
		[290,"花已提前搬走","Flowers moved early"],
		[281,"另一条通道","The coal passage"],
		[295,"只见外套，未见人","Only the coat"],
		[285,"煤灰与地板蜡","Soot and floor wax"],
		[302,"一个私人的问题","A question for Cole"]
	],
	[
		[305,"玛莎打破沉默","Martha speaks"],
		[310,"署名限期十年","Ten years of credit"],
		[331,"有缺口的金边杯","The chipped cup"],
		[313,"撕开的字据","A torn agreement"],
		[334,"两声都清脆","Two clear notes"],
		[323,"从抄书人到作者","Scribe to author"],
		[337,"重听原盘","The original plays"],
		[346,"一封假遗书","A false confession"]
	],
	[
		[354,"红封套的试探","The sleeve test"],
		[362,"科尔说出蓝鲸","Cole names the whale"],
		[379,"书房里的供述","A confession"],
		[366,"缺角只有两人知情","The torn tail"],
		[381,"七点零四分落针","Needle down at 7:04"],
		[398,"信封被拆开","The seal broken"],
		[409,"科尔越过庄园大门","Beyond the gate"],
		[413,"归还薇拉的署名","Vera's name restored"]
	]
]
const AXES = [
	["门外听见了什么","罗伊能证明什么","What Martin heard","What Roy witnessed"],
	["送茶的动作","书房的物证","The tea round","Physical traces"],
	["寻找失物","追查署名","Lost objects","Authorship"],
	["动力与声音","唱片与时间","Power and sound","Record and timing"],
	["商人房","中央大厅","Fenn's room","The hall"],
	["温室证词","另一条路线","Witness accounts","Another route"],
	["署名的来历","声音的来历","The byline","The voice"],
	["封套的去向","供述与出逃","The sleeve","Confession and flight"]
]
const READINGS = [
	["门外的人听见了回答，却没有见到说话的人。","The reply was heard through a closed door. Nobody saw who spoke."],
	["叩门声可以重演，七点半的检查却不能确定死亡时刻。","The knock can be repeated. The examination does not fix the time of death."],
	["包裹把镇纸与书联系起来。十二张蜡盘里缺了哪一张？","The wrapping links the weight to the novel. Which disc is missing?"],
	["电灯熄灭，发条唱机仍能转动。三分钟的空白让门后的时间需要重算。","The lights went out, but a spring still turned the disc. Three minutes change the timing."],
	["箱子被翻空，红封套失踪。两处现场都指向同一个问题。","An empty case and a missing sleeve leave one question between two rooms."],
	["看见外套，不能证明穿外套的人一直留在温室。","Seeing a coat does not prove its owner stayed in the glasshouse."],
	["字据给出了期限，杯声动摇了证词。罗伊决定用一封信试探。","The contract has a time limit. The cups cast doubt on a witness. Roy prepares a test."],
	["一条线索追到门外，另一条回到书的扉页。","One trail leads beyond the gate. The other ends on the title page."]
]
const LINKS = [[0,1],[0,2],[1,3],[2,4],[3,5],[4,6],[5,7],[6,7]]


## Each comparison joins earlier excerpts to a new observation. Never assert
## that a screenplay statement was an executed rule in the original recording.
const ADDITIONAL = [
	[32,"再版署名","A new byline"],
	[183,"箱底的暗锁","A hidden lock"],
	[195,"鲸鱼代替唱片","A paper decoy"]
]
const ECHOES = [
	[[12,18,20,17,42,45], "门外的回答","An answer through a door","罗伊的两分钟","Roy's two minutes","听到声音，能证明当时是谁在说话吗？","Can a voice prove who was speaking?"],
	[[12,51,90,18,65,69], "耳朵听见的时间","Time by ear","检查能确定什么","Limits of the exam","听到说话和确认存活是两件事。","A voice alone is not proof of life."],
	[[67,109,112,32,117,130], "失踪的镇纸","The missing weight","谁写了这本书","Who wrote the novel?","一张护封，把书房的物证和署名连在一起。","A book jacket links two inquiries."],
	[[12,90,176,155,160,164], "同一句话，三个出处","One phrase, three sources","停电不等于失声","Power is not sound","门外听见的话，可以由一张唱片重现。","A record can reproduce the words at the door."],
	[[195,204,249,183,222,232], "红封套的去向","The red sleeve","另一个藏身处","A second hiding place","封套和箱子都被动过。要找的是同一件东西吗？","Were both searches for the same thing?"],
	[[257,260,295,266,281,285], "人和外套","The man and his coat","可以走的路","Another way through","外套在温室，人未必在。","A coat cannot be an alibi."],
	[[51,331,334,81,310,313], "两只杯子的声响","The two cups","两半字据","Two halves of a deed","把分开的线索重新放在一起，原先的说法还站得住吗？","Do the accounts still fit together?"],
	[[195,362,398,130,310,413], "只有拆封后才能知道","Inside the sleeve","归还的名字","Returning the name","一处缺角揭开了秘密，一纸字据还原了署名。","A torn tail, a confession and a byline."]
]

