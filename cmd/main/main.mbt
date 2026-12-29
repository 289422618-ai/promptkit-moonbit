// Runnable demo for PromptKit. Run from the project root:
//   moon run cmd/main
// Author: San's

///|
const LIBRARY_TEXT : String = "## MV206 | Nine-second close-up\n" +
  "tags: portrait, close-up, 9s\n" +
  "category: video\n" +
  "cover: covers/MV206.webp\n" +
  "---\n" +
  "{{角色}} faces the camera for 9 seconds, {{镜头}} stays fixed, " +
  "skin and hair detail stays sharp.\n" +
  "===\n" +
  "## MV207 | City night drive\n" +
  "标签：汽车，夜景、运镜\n" +
  "分类：video\n" +
  "封面：covers/MV207.webp\n" +
  "---\n" +
  "A {{车型}} crosses {{城市}} at night, neon reflections on wet asphalt, " +
  "rear three-quarter tracking shot.\n" +
  "===\n" +
  "## MV208 | Product hero shot\n" +
  "tags: product, studio\n" +
  "category: image\n" +
  "---\n" +
  "{{产品}} on a dark reflective surface, single rim light, lots of negative space.\n"

///|
fn main {
  let entries = @lib.parse_library(LIBRARY_TEXT)
  let s = @lib.stats(entries)
  println("PromptKit demo")
  println(
    "entries=\{s.total} categories=\{s.categories} tags=\{s.tags} " +
    "with_variables=\{s.with_variables} with_cover=\{s.with_cover} " +
    "body_chars=\{s.total_body_chars}",
  )
  println("")
  println("Search \"night\":")
  for entry in @lib.search(entries, "night") {
    println("  [\{entry.id}] \{entry.title} (tags: \{entry.tags.join(", ")})")
  }
  println("")
  println("Tag \"汽车\":")
  for entry in @lib.filter_by_tag(entries, "汽车") {
    println("  [\{entry.id}] \{entry.title}")
  }
  println("")
  match @lib.find_by_id(entries, "MV207") {
    Some(entry) => {
      println(
        "Variables in MV207: \{@lib.extract_variables(entry.body).join(", ")}",
      )
      let filled = @lib.fill_template(entry.body, {
        "车型": "Mercedes-AMG GT 50",
        "城市": "雨后的城市街道",
      })
      println("Filled: " + filled.text)
      println("Missing: \{filled.missing.length()}")
    }
    None => println("MV207 not found")
  }
  println("")
  println("Without cover yet:")
  for entry in @lib.filter_without_cover(entries) {
    println("  [\{entry.id}] \{entry.title}")
  }
  println("")
  println("Validation issues: \{@lib.validate(entries).length()}")
  println("")
  println("JSON export:")
  println(@lib.export_json(entries))
}
