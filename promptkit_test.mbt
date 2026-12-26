// Blackbox tests for PromptKit's public API. Run with `moon test`.
// Author: San's

///|
const SAMPLE : String = "preamble that must be ignored\n" +
  "## MV206 | Nine-second close-up\n" +
  "tags: portrait, close-up, 9s\n" +
  "category: video\n" +
  "---\n" +
  "{{角色}} faces the camera for 9 seconds, {{镜头}} stays fixed.\n" +
  "===\n" +
  "## MV207 | City night drive\n" +
  "标签：汽车，夜景、运镜\n" +
  "分类：video\n" +
  "---\n" +
  "A car crosses the {{城市}} at night, neon reflections on wet asphalt.\n" +
  "===\n" +
  "## Untitled draft\n" +
  "Just a body, no metadata at all.\n"

///|
test "parse: headers, metadata, chinese keys, auto id, preamble" {
  let entries = @promptkit.parse_library(SAMPLE)
  assert_eq(entries.length(), 3)
  assert_eq(entries[0].id, "MV206")
  assert_eq(entries[0].title, "Nine-second close-up")
  assert_eq(entries[0].category, "video")
  assert_eq(entries[0].tags, ["portrait", "close-up", "9s"])
  assert_true(entries[0].body.contains("{{角色}}"))
  assert_eq(entries[1].tags, ["汽车", "夜景", "运镜"])
  assert_eq(entries[1].category, "video")
  assert_eq(entries[2].id, "P3")
  assert_eq(entries[2].title, "Untitled draft")
  assert_eq(entries[2].body, "Just a body, no metadata at all.")
}

///|
test "parse: CRLF input and header-only entry" {
  let entries = @promptkit.parse_library(
    "## A | One\r\n---\r\nbody\r\n## B | Two\r\n",
  )
  assert_eq(entries.length(), 2)
  assert_eq(entries[0].body, "body")
  assert_eq(entries[1].body, "")
}

///|
test "search: title, tag, body, case-insensitive, empty query" {
  let entries = @promptkit.parse_library(SAMPLE)
  assert_eq(@promptkit.search(entries, "close-up").length(), 1)
  assert_eq(@promptkit.search(entries, "NIGHT").length(), 1)
  assert_eq(@promptkit.search(entries, "汽车").length(), 1)
  assert_eq(@promptkit.search(entries, "video").length(), 2)
  assert_eq(@promptkit.search(entries, "").length(), 3)
  assert_eq(@promptkit.search(entries, "no-such-thing").length(), 0)
}

///|
test "filter by tag and category, find by id" {
  let entries = @promptkit.parse_library(SAMPLE)
  assert_eq(@promptkit.filter_by_tag(entries, "9S").length(), 1)
  assert_eq(@promptkit.filter_by_tag(entries, "9").length(), 0)
  assert_eq(@promptkit.filter_by_category(entries, "Video").length(), 2)
  match @promptkit.find_by_id(entries, "MV207") {
    Some(entry) => assert_eq(entry.title, "City night drive")
    None => fail("MV207 should exist")
  }
  assert_true(@promptkit.find_by_id(entries, "NOPE") is None)
}

///|
test "extract variables: order, dedupe, spaces, unclosed ignored" {
  let vars = @promptkit.extract_variables(
    "{{角色}} and {{ 镜头 }} then {{角色}} again, plus {{未闭合",
  )
  assert_eq(vars, ["角色", "镜头"])
  assert_eq(@promptkit.extract_variables("no variables"), [])
}

///|
test "fill template: values substituted, missing kept and reported" {
  let result = @promptkit.fill_template(
    "{{角色}} in {{城市}}, shot by {{镜头}}",
    { "角色": "雏田", "城市": "雨夜的街道" },
  )
  assert_eq(result.text, "雏田 in 雨夜的街道, shot by {{镜头}}")
  assert_eq(result.missing, ["镜头"])
  let full = @promptkit.fill_template("{{a}}-{{a}}", { "a": "x" })
  assert_eq(full.text, "x-x")
  assert_eq(full.missing, [])
}

///|
test "dedupe by body, duplicate ids, validate" {
  let entries = @promptkit.parse_library(
    "## A | One\ntags: x\n---\nsame body\n" +
    "## A | Two\n---\nSame Body\n" +
    "## B | Three\n---\n",
  )
  assert_eq(@promptkit.dedupe(entries).length(), 2)
  assert_eq(@promptkit.duplicate_ids(entries), ["A"])
  let issues = @promptkit.validate(entries)
  assert_true(issues.contains("A: duplicate id"))
  assert_true(issues.contains("B: empty body"))
  assert_true(issues.contains("B: no tags"))
  let clean = @promptkit.parse_library(SAMPLE)
  assert_eq(@promptkit.validate(clean), ["P3: no tags"])
}

///|
test "stats counts" {
  let entries = @promptkit.parse_library(SAMPLE)
  let s = @promptkit.stats(entries)
  assert_eq(s.total, 3)
  assert_eq(s.categories, 1)
  assert_eq(s.tags, 6)
  assert_eq(s.with_variables, 2)
  assert_true(s.total_body_chars > 0)
}

///|
test "sorting does not mutate the input" {
  let entries = @promptkit.parse_library(SAMPLE)
  let by_title = @promptkit.sort_by_title(entries)
  assert_eq(by_title[0].title, "City night drive")
  assert_eq(entries[0].title, "Nine-second close-up")
  let by_id = @promptkit.sort_by_id(entries)
  assert_eq(by_id[0].id, "MV206")
  assert_eq(by_id[2].id, "P3")
}

///|
test "markdown export round-trips through the parser" {
  let entries = @promptkit.parse_library(SAMPLE)
  let exported = @promptkit.export_markdown(entries)
  let reparsed = @promptkit.parse_library(exported)
  assert_eq(reparsed, entries)
}

///|
test "json export escapes quotes, backslashes and newlines" {
  assert_eq(@promptkit.json_escape("a\"b\\c\nd"), "a\\\"b\\\\c\\nd")
  let entries = @promptkit.parse_library(SAMPLE)
  let json = @promptkit.export_json(entries)
  assert_true(json.contains("\"id\": \"MV206\""))
  assert_true(json.contains("\"tags\": [\"汽车\", \"夜景\", \"运镜\"]"))
  assert_true(json.has_prefix("[\n"))
  assert_true(json.has_suffix("]\n"))
}
