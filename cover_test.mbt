// Blackbox tests for cover support (0.3.0). Run with `moon test`.
// Author: San's

///|
const COVER_SAMPLE : String = "## MV001 | With cover\n" +
  "tags: portrait\n" +
  "category: video\n" +
  "cover: covers/MV001.webp\n" +
  "---\n" +
  "body one\n" +
  "===\n" +
  "## MV002 | Chinese cover key\n" +
  "标签：汽车\n" +
  "封面：covers/MV002.webp\n" +
  "---\n" +
  "body two\n" +
  "===\n" +
  "## MV003 | No cover yet\n" +
  "tags: pending\n" +
  "---\n" +
  "body three\n"

///|
test "cover: parse english and chinese keys, missing cover is empty" {
  let entries = @promptkit.parse_library(COVER_SAMPLE)
  assert_eq(entries.length(), 3)
  assert_eq(entries[0].cover, "covers/MV001.webp")
  assert_eq(entries[1].cover, "covers/MV002.webp")
  assert_eq(entries[2].cover, "")
  // Old-format libraries without any cover line parse unchanged.
  let old = @promptkit.parse_library("## A | One\ntags: x\n---\nbody\n")
  assert_eq(old[0].cover, "")
  assert_eq(old[0].body, "body")
}

///|
test "cover: markdown round-trip and json field" {
  let entries = @promptkit.parse_library(COVER_SAMPLE)
  let exported = @promptkit.export_markdown(entries)
  assert_true(exported.contains("cover: covers/MV001.webp"))
  assert_true(exported.contains("cover: covers/MV002.webp"))
  // No cover line is written for entries without one.
  assert_eq(@promptkit.parse_library(exported), entries)
  let json = @promptkit.export_json(entries)
  assert_true(json.contains("\"cover\": \"covers/MV001.webp\""))
  assert_true(json.contains("\"cover\": \"\""))
}

///|
test "cover: stats.with_cover and cover filters" {
  let entries = @promptkit.parse_library(COVER_SAMPLE)
  let s = @promptkit.stats(entries)
  assert_eq(s.total, 3)
  assert_eq(s.with_cover, 2)
  let with_cover = @promptkit.filter_with_cover(entries)
  assert_eq(with_cover.length(), 2)
  assert_eq(with_cover[0].id, "MV001")
  assert_eq(with_cover[1].id, "MV002")
  let without = @promptkit.filter_without_cover(entries)
  assert_eq(without.length(), 1)
  assert_eq(without[0].id, "MV003")
}

///|
test "cover: missing cover is not a validation issue" {
  let entries = @promptkit.parse_library(COVER_SAMPLE)
  assert_eq(@promptkit.validate(entries), [])
}
