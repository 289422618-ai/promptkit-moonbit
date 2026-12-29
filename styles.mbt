// PromptKit style presets (0.6.0): ten built-in visual styles a prompt
// can be rendered in. Each preset carries its palette, material keywords,
// generator parameters and the subjects it suits, so a library entry can
// be re-skinned by appending `style_prompt(style, subject)`.
//
// Descriptions below are written for this project. The parameter strings
// use Midjourney-style flags (--p / --sref); with other generators, use
// the keywords and palette as plain prompt text instead.
//
// Author: San's
// License: MIT

///|
/// One visual style preset.
#derive(Eq, Debug)
pub(all) struct Style {
  /// Stable id, e.g. "frosted-prism".
  id : String
  /// Display name.
  name : String
  /// Palette as hex colors, dominant first.
  palette : Array[String]
  /// Palette shares in percent, same order as `palette`.
  palette_share : Array[Int32]
  /// Material / lighting keywords describing the look.
  keywords : Array[String]
  /// Generator parameter string, e.g. "--p oeqq35m --s 300 --ar 3:4".
  params : String
  /// Subjects this style suits, as searchable words.
  suitable : Array[String]
}

///|
/// The ten built-in style presets.
pub fn builtin_styles() -> Array[Style] {
  [
    {
      id: "frosted-prism",
      name: "磨砂色散插画",
      palette: ["#141E24", "#E85E9C", "#6ADBE6", "#E6EBF2"],
      palette_share: [44, 22, 20, 14],
      keywords: ["喷砂哑光微颗粒", "彩虹棱镜光晕", "暗底高反差", "低角度广角"],
      params: "--p oeqq35m --s 300 --ar 3:4",
      suitable: ["街头人物", "城市", "神兽", "暗调", "霓虹", "夜景"],
    },
    {
      id: "semi-realistic-fantasy",
      name: "半写实幻想CG",
      palette: ["#202836", "#EAE5DC", "#DFB168", "#DF464E"],
      palette_share: [40, 32, 18, 10],
      keywords: ["战损金属装甲", "烈日硬光逆光", "细腻丝质发丝", "极低机位仰拍"],
      params: "--p j43anr6 --s 250 --ar 3:4",
      suitable: ["骑士", "武士", "巨物", "角色海报", "幻想", "机甲"],
    },
    {
      id: "turquoise-coral-impasto",
      name: "翠湖珊瑚厚涂",
      palette: ["#1F5C6E", "#EA563D", "#F3E9D6", "#16353F"],
      palette_share: [42, 24, 20, 14],
      keywords: ["刮刀油画厚涂", "松石晴空", "珊瑚红动线", "笔触画布肌理"],
      params: "--p tjefy5v --s 220 --ar 3:4",
      suitable: ["海滨", "跑车", "阳光", "飞艇", "明快海报", "夏日"],
    },
    {
      id: "heavy-dieselpunk",
      name: "重工朋克",
      palette: ["#1D2629", "#5B8A96", "#E25B28", "#D9C5A8"],
      palette_share: [44, 24, 20, 12],
      keywords: ["冷青工业钢雾", "熔炉赤橙火光", "铆钉管道黄铜", "厚涂立体质感"],
      params: "--p cufmpc1 --s 260 --ar 3:4",
      suitable: ["工业", "高炉", "匠人", "雪雾", "朋克", "工厂"],
    },
    {
      id: "cold-white-gouache",
      name: "冷白水粉电影",
      palette: ["#1B2024", "#DCE3E6", "#889CA6", "#C68468"],
      palette_share: [46, 24, 18, 12],
      keywords: ["冷白荧光色调", "立体水粉块面", "电影景深", "利落轮廓切面"],
      params: "--p worf6mn --s 250 --ar 3:4",
      suitable: ["人物特写", "击剑", "雪地", "克制", "高级感", "电影"],
    },
    {
      id: "golden-backlit-anime",
      name: "逆光剧场动画",
      palette: ["#1E2C47", "#F3B34C", "#5579B0", "#FFF4DC"],
      palette_share: [40, 26, 20, 14],
      keywords: ["深海暮蓝天空", "黄金轮廓逆光", "发丝金边", "电影景深细节"],
      params: "--sref 5024602318 --sw 220 --s 250 --ar 3:4",
      suitable: ["青春", "教室", "黄昏", "提灯", "叙事动画", "少女"],
    },
    {
      id: "diagonal-cel-plane",
      name: "斜光块面插画",
      palette: ["#E4D1B8", "#3E4D45", "#B94435", "#242321"],
      palette_share: [42, 26, 18, 14],
      keywords: ["锐利斜切硬光", "套索块面褶皱", "哑光细腻肤色", "现代潮流人物"],
      params: "--p 1ah96vg --s 200 --ar 3:4",
      suitable: ["潮流人物", "穿搭", "杂志", "少年", "御姐", "滑板"],
    },
    {
      id: "cel-shaded-3d-anime",
      name: "赛璐璐三渲二",
      palette: ["#2C73BA", "#E03A2A", "#E8EEF2", "#1C232C"],
      palette_share: [40, 26, 20, 14],
      keywords: ["立体3D建模体积", "硬边赛璐璐色块", "锐利黑线描边", "广角透视"],
      params: "--p o262dco --s 240 --ar 3:4",
      suitable: ["动漫角色", "机能", "街头", "女剑", "机甲少年", "潮酷"],
    },
    {
      id: "felt-stop-motion",
      name: "毛绒定格微缩",
      palette: ["#B4BEA7", "#436345", "#C67448", "#E8DFCF"],
      palette_share: [40, 24, 22, 14],
      keywords: ["羊毛毡纤维肌理", "针织手作细节", "棚拍柔和漫光", "微缩木偶比例"],
      params: "--sref 1460685076 --sw 250 --s 250 --ar 3:4",
      suitable: ["萌宠", "柴犬", "橘猫", "小熊", "治愈", "手作"],
    },
    {
      id: "pastel-ink-storybook",
      name: "淡彩手绘绘本",
      palette: ["#E5EFE0", "#E3B054", "#88B4BA", "#635940"],
      palette_share: [46, 22, 18, 14],
      keywords: ["奶油纸底质感", "纤细手绘墨线", "治愈低饱和淡彩", "暖褐勾线"],
      params: "--sref 3925873398 --sw 250 --s 250 --ar 3:4 --niji 8",
      suitable: ["日常", "绘本", "单车", "面包店", "治愈", "童话"],
    },
  ]
}

///|
/// Look a built-in style up by id; `None` when unknown.
pub fn find_style(id : String) -> Style? {
  for style in builtin_styles() {
    if style.id == id {
      return Some(style)
    }
  }
  None
}

///|
/// Recommend built-in styles for a subject description: a style matches
/// when any of its suitable words or keywords appears in `subject`.
/// Returns matches in preset order; empty when nothing matches.
pub fn recommend_styles(subject : String) -> Array[Style] {
  let out : Array[Style] = []
  for style in builtin_styles() {
    let mut hit = false
    for word in style.suitable {
      if subject.contains(word) {
        hit = true
      }
    }
    for word in style.keywords {
      if subject.contains(word) {
        hit = true
      }
    }
    if hit {
      out.push(style)
    }
  }
  out
}

///|
/// Build a ready-to-paste prompt: subject, style keywords, parameters.
pub fn style_prompt(style : Style, subject : String) -> String {
  let mut text = subject
  for word in style.keywords {
    text = text + "，" + word
  }
  text + " " + style.params
}

///|
/// Expand a one-line idea into a complete video prompt with subject,
/// scene, action, style, camera and negative sections. Local template,
/// no model call. `style` may be `None` for a plain cinematic default.
pub fn expand_idea(
  idea : String,
  style : Style?,
  duration : String,
  aspect : String,
  camera : String,
) -> String {
  let (style_name, style_kw, style_params) = match style {
    Some(st) => {
      let mut kw = ""
      for i, word in st.keywords {
        kw = kw + (if i == 0 { "" } else { "，" }) + word
      }
      (st.name, kw, st.params)
    }
    None => ("电影感剧情", "电影感光影，浅景深，真实皮肤质感", "")
  }
  let mut text = "【一句话】" + idea + "\n\n"
  text = text + "**人物：** 以「" + idea +
    "」为主体，人物长相、发型、服装全程保持一致，表情自然，动作连贯不跳切。\n\n"
  text = text + "**场景：** 围绕主体展开的真实环境，光线方向统一，背景细节服务于氛围，不抢主体。\n\n"
  text = text + "**动作：** " + duration +
    "内完成一个完整动作弧线：开场建立画面，中段主体动作与眼神落点，结尾停在情绪最满的一帧。\n\n"
  text = text + "**风格：** " + style_name + "，" + style_kw + "。\n\n"
  text = text + "**镜头：** " + aspect + " 画幅，" + camera +
    "，单镜头连续画面，不拼接、不变色。\n\n"
  text = text + "**负面提示词：** 不要字幕，不要水印，不要多余人物，不要脸部变形，不要多手指，不要画面闪烁。"
  if style_params != "" {
    text = text + "\n\n**风格码：** " + style_params
  }
  text
}
