// Blackbox tests for style presets (0.6.0). Run with `moon test`.
// Author: San's

///|
test "styles: ten presets, each with palette, keywords and params" {
  let styles = @promptkit.builtin_styles()
  assert_eq(styles.length(), 10)
  for style in styles {
    assert_eq(style.palette.length(), 4)
    assert_eq(style.palette_share.length(), 4)
    assert_true(style.keywords.length() >= 3)
    assert_true(
      style.params.contains("--p ") || style.params.contains("--sref "),
    )
    assert_true(style.params.contains("--ar 3:4"))
  }
}

///|
test "styles: find by id, unknown id is None" {
  let felt = @promptkit.find_style("felt-stop-motion")
  assert_true(felt is Some(_))
  match felt {
    Some(style) => assert_eq(style.name, "毛绒定格微缩")
    None => assert_true(false)
  }
  assert_true(@promptkit.find_style("no-such-style") is None)
}

///|
test "styles: recommend by subject words" {
  let pets = @promptkit.recommend_styles("一只橘猫在窗边")
  assert_true(pets.length() >= 1)
  assert_eq(pets[0].id, "felt-stop-motion")
  let none = @promptkit.recommend_styles("量子纠缠实验记录")
  assert_eq(none.length(), 0)
}

///|
test "styles: style_prompt joins subject, keywords and params" {
  match @promptkit.find_style("golden-backlit-anime") {
    Some(style) => {
      let prompt = @promptkit.style_prompt(style, "教室窗边的少女")
      assert_true(prompt.has_prefix("教室窗边的少女"))
      assert_true(prompt.contains("黄金轮廓逆光"))
      assert_true(prompt.has_suffix("--sref 5024602318 --sw 220 --s 250 --ar 3:4"))
    }
    None => assert_true(false)
  }
}

///|
test "styles: expand_idea builds full prompt sections" {
  let text = @promptkit.expand_idea(
    "雨夜便利店门口，女孩回头看镜头",
    @promptkit.find_style("frosted-prism"),
    "10秒",
    "9:16",
    "缓慢推进",
  )
  assert_true(text.contains("**人物：**"))
  assert_true(text.contains("**场景：**"))
  assert_true(text.contains("**动作：** 10秒"))
  assert_true(text.contains("**镜头：** 9:16 画幅，缓慢推进"))
  assert_true(text.contains("**负面提示词：**"))
  assert_true(text.contains("--p oeqq35m"))
  let plain = @promptkit.expand_idea("海边日出", None, "5秒", "16:9", "固定机位")
  assert_true(plain.contains("电影感剧情"))
  assert_true(!plain.contains("**风格码：**"))
}
