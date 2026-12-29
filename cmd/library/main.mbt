// Validate the bundled original example library with PromptKit itself.
// The text below mirrors examples/library.txt (72 original entries);
// embedding it keeps this demo runnable without file IO.
// Run from the project root:  moon run cmd/library
// Author: San's

///|
const LIBRARY_TEXT : String = "PromptKit 原创示例库（本仓库作者自写，条目场景与文字均为原创）\n\n## PK001 | 阳台浇花打招呼\ntags: 阳台, 清晨, 治愈\ncategory: 日常陪伴\ncover: covers/PK001.webp\n---\n竖屏手持镜头，{{角色}}在阳台给一排小盆栽浇水，听见动静抬头笑一下，说：{{台词}}。晨光从栏杆外斜进来，水珠在叶尖闪，画面停在她把水壶放下的动作。\n===\n## PK002 | 超市推车选酸奶\ntags: 超市, 生活, 跟拍\ncategory: 日常陪伴\n" +
  "cover: covers/PK002.webp\n---\n跟拍成年女生推着购物车慢慢走，在冷柜前拿起两盒酸奶左右比，扭头问镜头选哪个。货架灯光均匀，背景人声很轻，最后把一盒放进车里推走。\n===\n## PK003 | 雨天门口递伞\ntags: 雨天, 门口, 温情\ncategory: 日常陪伴\ncover: covers/PK003.webp\n---\n固定机位拍玄关，{{角色}}撑开一把{{颜色}}雨伞递向镜头，雨声贴近，伞面水珠滚落。她小声提醒路上滑，镜头接过伞走进雨里回头看她挥手。\n===\n## PK004 | 厨房试吃新菜\n" +
  "tags: 厨房, 试吃, 烟火气\ncategory: 日常陪伴\ncover: covers/PK004.webp\n---\n灶台边热气升起，成年男生夹起一筷子刚出锅的菜吹了吹，递到镜头前请先尝。抽油烟机声作底，窗外天色发蓝，结尾他自己也吃一口点头。\n===\n## PK005 | 沙发拼图下午\ntags: 客厅, 拼图, 慢生活\ncategory: 日常陪伴\ncover: covers/PK005.webp\n---\n俯拍茶几上的拼图，{{角色}}趴在沙发边找一块{{图案}}碎片，找到了轻轻按进去。阳光在地毯上慢慢移动，猫在旁边睡着，全程不说话只有纸片轻响。\n" +
  "===\n## PK006 | 楼下取快递\ntags: 小区, 傍晚, 日常\ncategory: 日常陪伴\ncover: \n---\n傍晚跟拍下楼取快递，成年女生抱着纸箱往回走，路灯刚亮。她把箱子换到另一边胳膊，对镜头说今晚拆箱，单元门在身后合上。\n===\n## PK007 | 电梯里整理刘海\ntags: 自拍, 电梯, 碎片\ncategory: 自拍日常\ncover: covers/PK007.webp\n" +
  "---\n手机前置自拍，成年女生在电梯里对着镜面整理刘海，楼层数字跳动。她冲镜头眨一下眼，门开时自然转身走出去，画面轻微晃动。\n===\n## PK008 | 工位午休伸懒腰\ntags: 自拍, 办公室, 午休\ncategory: 自拍日常\ncover: covers/PK008.webp\n---\n{{角色}}把手机靠在水杯边自拍，摘下耳机伸个懒腰，打了个小哈欠。窗边光线柔和，桌上摊着{{物品}}，她趴下前对镜头比了个休息的手势。\n===\n## PK009 | 试衣间转一圈\ntags: 自拍, 穿搭, 试衣\n" +
  "category: 自拍日常\ncover: covers/PK009.webp\n---\n试衣间镜前自拍，成年女生穿{{服装}}慢慢转一圈，裙摆或衣角轻轻摆动。她凑近看领口细节，退后两步点头，镜面边缘露出挂着的另外两件衣服。\n===\n## PK010 | 夜跑后擦汗\ntags: 自拍, 夜跑, 运动\ncategory: 自拍日常\ncover: covers/PK010.webp\n---\n夜跑结束的自拍，成年男生额头有汗，拧开水瓶喝一口，路灯在他身后连成一串。他喘着气对镜头报今天的公里数，笑得有点得意。\n===\n" +
  "## PK011 | 化妆台最后一笔\ntags: 自拍, 妆容, 近景\ncategory: 自拍日常\ncover: covers/PK011.webp\n---\n近景自拍，{{角色}}在化妆台前补最后一笔{{妆品}}，抿了抿唇检查两边。她把头发拨到耳后，对镜头笑一下，台灯暖光落在侧脸。\n===\n## PK012 | 天台风把头发吹乱\ntags: 自拍, 天台, 风\ncategory: 自拍日常\ncover: \n---\n" +
  "天台自拍，风把成年女生的长发吹得乱飞，她一边笑一边用手压住。身后是傍晚的城市天际线，她对镜头喊风太大了，画面被风吹得发抖。\n===\n## PK013 | 桥头卖花姑娘\ntags: 古风, 桥, 市井\ncategory: 古风场景\ncover: covers/PK013.webp\n---\n清晨薄雾里，卖花姑娘挑着花担走过石桥，竹篮里是刚摘的{{花名}}。她在桥头停下整理花束，河面有渔船缓缓划过，远处传来更夫的梆子声。\n===\n## PK014 | 书院窗边抄诗\ntags: 古风, 书院, 静\ncategory: 古风场景\n" +
  "cover: covers/PK014.webp\n---\n书院窗边，年轻书生蘸墨抄写诗句，笔尖停顿后继续。窗外竹影摇动，案上镇纸压着半张纸，镜头从砚台慢慢移到他专注的侧脸。\n===\n## PK015 | 茶楼听说书\ntags: 古风, 茶楼, 热闹\ncategory: 古风场景\ncover: covers/PK015.webp\n---\n茶楼二楼，{{角色}}端着盖碗听楼下说书，听到精彩处跟着众人拍手。醒木一响满堂安静，窗外街市人来人往，热气从茶碗里升起来。\n===\n## PK016 | 雪夜提灯归家\n" +
  "tags: 古风, 雪夜, 灯笼\ncategory: 古风场景\ncover: covers/PK016.webp\n---\n雪夜小巷，成年女子提着纸灯笼深一脚浅一脚往家走，灯光照亮飘雪。她在自家门前抖掉肩上的雪，门环轻响，屋里透出暖黄的光。\n===\n## PK017 | 荷塘采莲小船\ntags: 古风, 荷塘, 夏日\ncategory: 古风场景\ncover: covers/PK017.webp\n---\n小船穿过荷叶丛，采莲女把莲蓬放进竹筐，惊起一只蜻蜓。{{时段}}的光落在水面上，她哼着不成调的小曲，船桨划出细细的波纹。\n" +
  "===\n## PK018 | 山寺钟声清晨\ntags: 古风, 山寺, 清晨\ncategory: 古风场景\ncover: \n---\n山寺清晨，僧人撞响大钟，钟声在山谷里回荡。台阶上有扫落叶的小沙弥，香炉青烟直上，镜头从钟楼缓缓拉远到云雾里的山门。\n===\n## PK019 | 老街修鞋摊\ntags: 城市, 老街, 手艺\ncategory: 城市漫游\ncover: covers/PK019.webp\n" +
  "---\n老街转角的修鞋摊，老师傅戴着老花镜钉鞋掌，锤子起落有节奏。{{角色}}坐在小板凳上等，旁边晾着一排修好的鞋，街口有自行车铃声。\n===\n## PK020 | 地铁换乘人流\ntags: 城市, 地铁, 通勤\ncategory: 城市漫游\ncover: covers/PK020.webp\n---\n地铁换乘通道延时摄影，人流像河水一样分合，广告灯箱一格格亮着。镜头固定在立柱旁，最后画面慢下来，一个人逆着人流小跑赶车。\n===\n## PK021 | 天桥看晚高峰\ntags: 城市, 天桥, 车流\n" +
  "category: 城市漫游\ncover: covers/PK021.webp\n---\n站在天桥上俯拍晚高峰，车灯连成两条光带，{{交通工具}}从桥下穿过。风把镜头吹得轻晃，远处高楼的窗户一盏盏亮起来。\n===\n## PK022 | 菜市场挑番茄\ntags: 城市, 菜市, 生活\ncategory: 城市漫游\ncover: covers/PK022.webp\n---\n菜市场摊位前，成年阿姨拿起番茄掂了掂，又放下换一个，摊主笑着多塞一把小葱。镜头贴近菜筐的水珠，背景吆喝声此起彼伏。\n===\n" +
  "## PK023 | 书店角落翻旧书\ntags: 城市, 书店, 安静\ncategory: 城市漫游\ncover: covers/PK023.webp\n---\n独立书店角落，{{角色}}抽出一本旧书翻到扉页，手指停在手写的日期上。店里放着轻音乐，窗边有人写字，镜头停在书页泛黄的边缘。\n===\n## PK024 | 江边夜市收摊\ntags: 城市, 夜市, 收摊\ncategory: 城市漫游\ncover: \n---\n" +
  "夜市收尾时分，摊主把灯串一串串摘下，折叠桌椅摞起来。江风吹动塑料布，最后一锅{{小吃}}冒着热气，环卫车从街口慢慢开过。\n===\n## PK025 | 草原云影移动\ntags: 自然, 草原, 延时\ncategory: 自然风光\ncover: covers/PK025.webp\n---\n延时镜头拍草原，云朵的影子在大地上缓慢移动，羊群像白点散开又聚拢。远山轮廓清晰，风吹草浪一层层推向镜头。\n===\n## PK026 | 瀑布边的水雾\ntags: 自然, 瀑布, 清凉\ncategory: 自然风光\n" +
  "cover: covers/PK026.webp\n---\n{{地点}}的瀑布从岩壁跌落，水雾在阳光里挂出小彩虹。镜头贴近水潭边的青苔，水珠溅上镜片，轰鸣声盖过一切。\n===\n## PK027 | 秋林落叶小径\ntags: 自然, 秋天, 森林\ncategory: 自然风光\ncover: covers/PK027.webp\n---\n林间小径铺满落叶，镜头低角度向前推进，脚步踩出沙沙声。阳光从枝叶缝隙漏下来，一只松鼠抱着松果窜上树干。\n===\n## PK028 | 海岛退潮赶海\n" +
  "tags: 自然, 海岛, 赶海\ncategory: 自然风光\ncover: covers/PK028.webp\n---\n退潮后的滩涂亮得像镜子，{{角色}}提着小桶弯腰找贝壳，远处渔船搁在浅滩上。海风带着咸味，天边云层被夕阳染成粉色。\n===\n## PK029 | 雪山脚下经幡\ntags: 自然, 雪山, 风\ncategory: 自然风光\ncover: covers/PK029.webp\n---\n雪山脚下经幡被风吹得猎猎作响，镜头从幡绳摇到雪峰。草甸上牦牛低头吃草，云影掠过山坡，空气透亮得能看清岩纹。\n" +
  "===\n## PK030 | 雨后梯田反光\ntags: 自然, 梯田, 雨后\ncategory: 自然风光\ncover: \n---\n雨后梯田层层反光，像碎镜子铺满山坡。农人牵着水牛走过田埂，倒影跟着晃，镜头缓缓升起露出整片山谷。\n===\n## PK031 | 巷口面馆挑面\ntags: 美食, 面馆, 烟火\ncategory: 美食探店\ncover: covers/PK031.webp\n" +
  "---\n巷口小面馆，师傅把面挑进碗里浇上{{浇头}}，热气扑上镜头。食客掰开一次性筷子拌匀，吸溜一口，墙上菜单被油烟熏得发黄。\n===\n## PK032 | 烘焙店出炉时刻\ntags: 美食, 烘焙, 治愈\ncategory: 美食探店\ncover: covers/PK032.webp\n---\n烘焙店烤箱打开，{{面包}}金黄鼓起，店员戴着厚手套把托盘端出来。黄油香气仿佛透过屏幕，橱窗外有人停下脚步往里看。\n===\n## PK033 | 夜市烤串翻面\ntags: 美食, 夜市, 烧烤\n" +
  "category: 美食探店\ncover: covers/PK033.webp\n---\n烤架上肉串滋滋冒油，摊主撒一把孜然翻面，火星溅起。镜头贴近焦香的边缘，旁边冰柜里汽水瓶挂着水珠。\n===\n## PK034 | 茶馆盖碗茶\ntags: 美食, 茶馆, 慢\ncategory: 美食探店\ncover: covers/PK034.webp\n---\n老茶馆里伙计提着长嘴壶凌空添水，水线稳稳落进盖碗。{{角色}}用碗盖撇开茶叶，听邻桌摆龙门阵，竹椅吱呀作响。\n===\n" +
  "## PK035 | 水果摊切西瓜\ntags: 美食, 水果, 夏天\ncategory: 美食探店\ncover: covers/PK035.webp\n---\n水果摊老板手起刀落切开西瓜，红瓤黑籽，汁水顺着刀面流。顾客接过一块当场咬下，冰柜嗡嗡响，夏天的蝉声在背景里。\n===\n## PK036 | 深夜便利店关东煮\ntags: 美食, 便利店, 深夜\ncategory: 美食探店\ncover: \n---\n" +
  "深夜便利店，{{角色}}站在关东煮锅前犹豫，店员帮她夹起{{食材}}装进纸杯。窗外街道空荡，店里灯光白亮，她端着杯子坐在窗边吃。\n===\n## PK037 | 橘猫占领键盘\ntags: 萌宠, 猫, 搞笑\ncategory: 萌宠日常\ncover: covers/PK037.webp\n---\n橘猫整只趴在键盘上，屏幕跳出一串乱码，主人无奈地把手悬在半空。猫尾巴有一下没一下扫过鼠标，眼睛眯成一条缝。\n===\n## PK038 | 小狗雨衣出门\ntags: 萌宠, 狗, 雨天\ncategory: 萌宠日常\n" +
  "cover: covers/PK038.webp\n---\n小狗穿着{{颜色}}雨衣站在门口，帽子耷拉下来遮住一只眼睛。主人蹲下帮它扶正，它兴奋地原地转圈，爪子在地垫上踩出湿印。\n===\n## PK039 | 仓鼠囤瓜子\ntags: 萌宠, 仓鼠, 可爱\ncategory: 萌宠日常\ncover: covers/PK039.webp\n---\n仓鼠把瓜子一颗颗塞进腮帮子，脸颊鼓成两个小包。它跑回小屋又探出头，胡须抖动，镜头贴近玻璃拍它的小爪子。\n===\n## PK040 | 鹦鹉学门铃\n" +
  "tags: 萌宠, 鹦鹉, 搞笑\ncategory: 萌宠日常\ncover: covers/PK040.webp\n---\n鹦鹉站在架子上学门铃声，学得惟妙惟肖，主人几次起身去开门都扑空。它歪头看着镜头，又叫了一声，翅膀得意地抖了抖。\n===\n## PK041 | 金毛叼拖鞋\ntags: 萌宠, 金毛, 温情\ncategory: 萌宠日常\ncover: covers/PK041.webp\n---\n金毛叼着拖鞋小跑过来，把鞋放在{{角色}}脚边，尾巴摇成螺旋桨。它坐下仰头等夸奖，眼睛亮晶晶，地板上留下一串脚印。\n" +
  "===\n## PK042 | 猫咪窗台看鸟\ntags: 萌宠, 猫, 窗台\ncategory: 萌宠日常\ncover: \n---\n猫咪蹲在窗台上盯着外面的麻雀，尾巴尖轻轻抽动，发出咔咔声。玻璃上映出它的影子，麻雀飞走后它回头看镜头，一脸不甘心。\n===\n## PK043 | 晨跑过桥\ntags: 运动, 跑步, 清晨\ncategory: 运动活力\ncover: covers/PK043.webp\n" +
  "---\n清晨跟拍跑者过桥，呼吸带出白气，桥下江面有薄雾。{{角色}}的脚步声和心跳声叠在一起，太阳从楼群后面升起来。\n===\n## PK044 | 球场三分绝杀\ntags: 运动, 篮球, 热血\ncategory: 运动活力\ncover: covers/PK044.webp\n---\n街头球场最后一攻，球员运球晃开防守，后撤步三分出手，球在空中划弧线。围观人群屏住呼吸，球进网的瞬间全场跳起来。\n===\n## PK045 | 滑板碗池腾空\ntags: 运动, 滑板, 街头\n" +
  "category: 运动活力\ncover: covers/PK045.webp\n---\n滑手从碗池边缘冲起腾空，板在脚下翻转，落地时轮子擦出声响。镜头低角度跟随，夕阳把影子拉得很长。\n===\n## PK046 | 瑜伽天台日出\ntags: 运动, 瑜伽, 日出\ncategory: 运动活力\ncover: covers/PK046.webp\n---\n天台上{{角色}}铺开瑜伽垫，迎着日出做拜日式，动作缓慢连贯。城市还在苏醒，远处有早班公交驶过，呼吸声清晰可闻。\n===\n" +
  "## PK047 | 骑行爬坡登顶\ntags: 运动, 骑行, 山路\ncategory: 运动活力\ncover: covers/PK047.webp\n---\n骑行者咬牙爬最后一段坡，汗水滴在车架上，登顶后单手扶把举起水壶。山风灌满衣衫，脚下是盘山公路和层层梯田。\n===\n## PK048 | 泳池出发跳水\ntags: 运动, 游泳, 出发\ncategory: 运动活力\ncover: \n---\n" +
  "泳池边发令声响，选手跃入水中，水花压得很小。水下镜头跟拍划臂蹬腿，气泡串串上升，池底蓝线快速后退。\n===\n## PK049 | 晨会白板涂改\ntags: 职场, 会议, 团队\ncategory: 职场日常\ncover: covers/PK049.webp\n---\n晨会白板前，{{角色}}把昨天的计划划掉重写，同事们端着咖啡提意见。马克笔声沙沙，窗外阳光照进会议室，有人把便利贴贴满一角。\n===\n## PK050 | 工位绿植浇水\ntags: 职场, 工位, 治愈\ncategory: 职场日常\n" +
  "cover: covers/PK050.webp\n---\n午休时给工位绿植浇水，水珠落在叶片上，旁边显示器还亮着待办清单。镜头慢慢推近新芽，办公室背景声渐渐安静下来。\n===\n## PK051 | 加班夜宵分食\ntags: 职场, 加班, 夜宵\ncategory: 职场日常\ncover: covers/PK051.webp\n---\n深夜办公室只剩一排工位亮着，几个人分食一盒{{夜宵}}，键盘声停了。有人伸懒腰看窗外，城市灯火像星星落在地面。\n===\n## PK052 | 新人第一天领电脑\n" +
  "tags: 职场, 新人, 入职\ncategory: 职场日常\ncover: covers/PK052.webp\n---\n新人抱着新电脑跟在行政身后找工位，工牌挂绳晃来晃去。同事们抬头打招呼，她把背包放下，深吸一口气按下开机键。\n===\n## PK053 | 仓库盘点扫码\ntags: 职场, 仓库, 盘点\ncategory: 职场日常\ncover: covers/PK053.webp\n---\n仓库货架间，工作人员推着小车逐件扫码，滴滴声不断。{{角色}}爬上梯子核对顶层箱子，灰尘在光柱里飘，清单一项项打勾。\n" +
  "===\n## PK054 | 客服耳机微笑\ntags: 职场, 客服, 微笑\ncategory: 职场日常\ncover: \n---\n客服戴着耳机对屏幕微笑，手指在键盘上飞快记录。挂断后她摘下耳机揉揉耳朵，端起水杯喝一口，又迎接下一通来电。\n===\n## PK055 | 古镇清晨石板路\ntags: 旅行, 古镇, 清晨\ncategory: 旅行打卡\ncover: covers/PK055.webp\n" +
  "---\n古镇清晨石板路还湿着，{{角色}}拖着小行李箱走过，轮子声在巷子里回响。早餐铺子掀开蒸笼，白气漫过青瓦屋檐。\n===\n## PK056 | 山顶云海日出\ntags: 旅行, 山顶, 云海\ncategory: 旅行打卡\ncover: covers/PK056.webp\n---\n山顶观景台人群裹着外套等日出，云海在脚下翻涌。太阳跃出云层的瞬间有人欢呼，镜头从人群剪影摇到金色云海。\n===\n## PK057 | 海边灯塔黄昏\ntags: 旅行, 灯塔, 黄昏\n" +
  "category: 旅行打卡\ncover: covers/PK057.webp\n---\n灯塔在黄昏里亮起第一束光，{{角色}}沿着礁石小路往回走。海浪拍岸，渔船的灯一盏盏亮起，天色从橙红渐变成深蓝。\n===\n## PK058 | 沙漠驼队剪影\ntags: 旅行, 沙漠, 驼队\ncategory: 旅行打卡\ncover: covers/PK058.webp\n---\n沙丘脊线上驼队缓缓前行，剪影被夕阳拉长。风卷起细沙，铃铛声若隐若现，镜头固定直到队伍走下沙丘背面。\n===\n" +
  "## PK059 | 雪乡木屋炊烟\ntags: 旅行, 雪乡, 冬天\ncategory: 旅行打卡\ncover: covers/PK059.webp\n---\n雪乡木屋顶积着厚雪，炊烟笔直升起。{{角色}}推开院门，雪从门楣上簌簌落下，屋里传来炖菜的香气和笑声。\n===\n## PK060 | 湖畔露营帐篷\ntags: 旅行, 露营, 湖畔\ncategory: 旅行打卡\ncover: \n---\n" +
  "湖畔帐篷前支起小桌，{{角色}}煮着一壶茶看水面倒影。远山轮廓倒映湖中，偶尔有鱼跃出水面，晚风把帐篷布吹得轻响。\n===\n## PK061 | 除夕包饺子\ntags: 节日, 除夕, 饺子\ncategory: 节日氛围\ncover: covers/PK061.webp\n---\n除夕厨房一家人围桌包饺子，面粉沾在鼻尖上。{{角色}}把一枚硬币包进饺子做记号，电视里晚会声作背景，窗外有零星鞭炮。\n===\n## PK062 | 中秋阳台赏月\ntags: 节日, 中秋, 月亮\ncategory: 节日氛围\n" +
  "cover: covers/PK062.webp\n---\n中秋夜阳台摆着月饼和柚子，一家人抬头看圆月。孩子用手指比划月亮大小，茶杯热气升起，远处楼群窗户亮着暖光。\n===\n## PK063 | 端午河边龙舟\ntags: 节日, 端午, 龙舟\ncategory: 节日氛围\ncover: covers/PK063.webp\n---\n河边龙舟竞渡，鼓手敲得震天响，船桨齐刷刷入水。岸边观众挥着小旗，{{角色}}举着粽子边吃边喊加油，水花溅上石阶。\n===\n## PK064 | 生日吹蜡烛\n" +
  "tags: 节日, 生日, 蛋糕\ncategory: 节日氛围\ncover: covers/PK064.webp\n---\n关灯的房间里蛋糕蜡烛摇曳，{{角色}}闭眼许愿，朋友们小声唱生日歌。她一口气吹灭蜡烛，掌声和笑声一起响起来。\n===\n## PK065 | 圣诞市集热红酒\ntags: 节日, 市集, 冬日\ncategory: 节日氛围\ncover: covers/PK065.webp\n---\n冬日市集灯串闪烁，摊主把热饮倒进马克杯，香气混着松枝味。{{角色}}捧着杯子暖手，呵出的白气在灯光里散开。\n" +
  "===\n## PK066 | 元宵灯会猜谜\ntags: 节日, 元宵, 灯会\ncategory: 节日氛围\ncover: \n---\n元宵灯会人头攒动，灯谜条在风里翻飞。{{角色}}踮脚读一条谜面，朋友在旁边出主意，猜中后摊主递来一盏小兔子灯。\n===\n## PK067 | 空间站看地球\ntags: 科幻, 太空, 地球\ncategory: 科幻幻想\ncover: covers/PK067.webp\n" +
  "---\n空间站舷窗边，宇航员漂浮着看地球缓缓转动，云层和海洋在脚下。舱内仪器轻响，她伸手轻触玻璃，倒影和蓝色星球重叠。\n===\n## PK068 | 机器人学做饭\ntags: 科幻, 机器人, 搞笑\ncategory: 科幻幻想\ncover: covers/PK068.webp\n---\n家用机器人系着围裙学煎蛋，机械臂小心翼翼翻面，蛋黄还是破了。它歪头分析失败原因，屏幕上跳出一行重新学习的字。\n===\n## PK069 | 海底城市玻璃穹顶\ntags: 科幻, 海底, 城市\n" +
  "category: 科幻幻想\ncover: covers/PK069.webp\n---\n海底城市玻璃穹顶外鱼群游过，{{角色}}站在观景廊里看鲸鱼的影子掠过头顶。穹顶内灯光柔和，孩子们贴着玻璃挥手。\n===\n## PK070 | 时间邮局寄信\ntags: 幻想, 邮局, 时间\ncategory: 科幻幻想\ncover: covers/PK070.webp\n---\n时间邮局里，老邮差把信塞进标着年份的格子。{{角色}}写给十年后的自己，封口时犹豫了一下，又在信封角画了个小太阳。\n===\n" +
  "## PK071 | 云端列车进站\ntags: 幻想, 列车, 云端\ncategory: 科幻幻想\ncover: covers/PK071.webp\n---\n列车穿过云层驶进悬浮车站，车门打开涌出雾气。乘客提着行李走下站台，脚下是翻滚的云海，广播声在高空显得遥远。\n===\n## PK072 | 森林精灵修路灯\ntags: 幻想, 森林, 精灵\ncategory: 科幻幻想\ncover: \n---\n" +
  "夜幕森林里，小精灵提着工具箱修理一盏蘑菇路灯，萤火虫在旁边打光。灯亮起的瞬间，整条林间小路的路灯次第亮起。\n===\n\n"

///|
fn main {
  let entries = @lib.parse_library(LIBRARY_TEXT)
  let s = @lib.stats(entries)
  println("PromptKit original library check")
  println(
    "entries=\{s.total} categories=\{s.categories} tags=\{s.tags} " +
    "with_variables=\{s.with_variables} with_cover=\{s.with_cover} " +
    "body_chars=\{s.total_body_chars}",
  )
  println("validation issues: \{@lib.validate(entries).length()}")
  println("duplicate ids: \{@lib.duplicate_ids(entries).length()}")
  println("without cover: \{@lib.filter_without_cover(entries).length()}")
  println("category 古风场景: \{@lib.filter_by_category(entries, "古风场景").length()}")
  println("tag 清晨: \{@lib.filter_by_tag(entries, "清晨").length()}")
  println("search_all \"清晨 镜头\": \{@lib.search_all(entries, "清晨 镜头").length()}")
  println("distinct variables: \{@lib.variable_names(entries).length()}")
  let roundtrip = @lib.parse_library(@lib.export_markdown(entries))
  println("markdown round-trip entries: \{roundtrip.length()}")
}
