// Blackbox tests for PromptKit's analytics API. Run with `moon test`.
// Author: San's

///|
const ANALYTICS_SAMPLE : String = "## MV206 | Nine-second close-up\n" +
  "tags: portrait, night, 9s\n" +
  "category: video\n" +
  "---\n" +
  "{{角色}} faces the camera, {{镜头}} stays fixed.\n" +
  "===\n" +
  "## MV207 | City night drive\n" +
  "tags: 汽车, night\n" +
  "category: video\n" +
  "---\n" +
  "A car crosses the {{城市}} at night.\n" +
  "===\n" +
  "## MV208 | Product hero shot\n" +
  "tags: product, studio\n" +
  "category: image\n" +
  "---\n" +
  "A finished prompt with no variables.\n"

///|
test "search_all: every term must match" {
  let entries = @promptkit.parse_library(ANALYTICS_SAMPLE)
  assert_eq(@promptkit.search_all(entries, "night").length(), 2)
  assert_eq(@promptkit.search_all(entries, "night 汽车").length(), 1)
  assert_eq(@promptkit.search_all(entries, "night product").length(), 0)
  assert_eq(@promptkit.search_all(entries, "  ").length(), 3)
}

///|
test "tag_counts and category_counts: most-used first" {
  let entries = @promptkit.parse_library(ANALYTICS_SAMPLE)
  let tags = @promptkit.tag_counts(entries)
  assert_eq(tags.length(), 6)
  assert_eq(tags[0].name, "night")
  assert_eq(tags[0].count, 2)
  let categories = @promptkit.category_counts(entries)
  assert_eq(categories.length(), 2)
  assert_eq(categories[0].name, "video")
  assert_eq(categories[0].count, 2)
  assert_eq(categories[1].name, "image")
  assert_eq(categories[1].count, 1)
}

///|
test "variable_names: whole-library index, sorted, de-duplicated" {
  let entries = @promptkit.parse_library(ANALYTICS_SAMPLE)
  let names = @promptkit.variable_names(entries)
  assert_eq(names.length(), 3)
  assert_true(names.contains("角色"))
  assert_true(names.contains("镜头"))
  assert_true(names.contains("城市"))
}

///|
test "entries with and without variables partition the library" {
  let entries = @promptkit.parse_library(ANALYTICS_SAMPLE)
  assert_eq(@promptkit.entries_with_variables(entries).length(), 2)
  let plain = @promptkit.entries_without_variables(entries)
  assert_eq(plain.length(), 1)
  assert_eq(plain[0].id, "MV208")
}
