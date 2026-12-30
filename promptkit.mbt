// PromptKit — a small, dependency-free MoonBit library for managing a
// plain-text prompt library: parse, search, filter, fill `{{variables}}`,
// de-duplicate, validate, and export to Markdown / JSON.
//
// Author: San's
// License: MIT

///|
/// One prompt-library entry.
#derive(Eq, Debug)
pub(all) struct Entry {
  id : String
  title : String
  category : String
  tags : Array[String]
  /// Cover image reference (path or URL) for browsing the library
  /// visually; "" means no cover yet. The library stores only the
  /// reference, never image bytes.
  cover : String
  body : String
}

///|
/// Result of filling a template: the rendered text plus the names of any
/// variables that had no supplied value (their placeholders are kept).
#derive(Eq, Debug)
pub(all) struct FillResult {
  text : String
  missing : Array[String]
}

///|
/// Aggregate numbers about a library, for a quick health check.
#derive(Eq, Debug)
pub(all) struct Stats {
  total : Int32
  categories : Int32
  tags : Int32
  total_body_chars : Int32
  with_variables : Int32
  with_cover : Int32
}

///|
fn trimmed(s : String) -> String {
  s.trim().to_owned()
}

///|
fn strip_cr(line : String) -> String {
  if line.has_suffix("\r") {
    line[0:line.length() - 1].to_owned()
  } else {
    line
  }
}

///|
fn split_lines(text : String) -> Array[String] {
  let lines : Array[String] = []
  for part in text.split("\n") {
    lines.push(strip_cr(part.to_owned()))
  }
  lines
}

///|
/// If `s` starts with `prefix`, return the rest; otherwise `None`.
fn after_prefix(s : String, prefix : String) -> String? {
  match s.strip_prefix(prefix) {
    Some(rest) => Some(rest.to_owned())
    None => None
  }
}

///|
/// First matching prefix wins; used for English/Chinese metadata keys.
fn after_any_prefix(s : String, prefixes : Array[String]) -> String? {
  for prefix in prefixes {
    match after_prefix(s, prefix) {
      Some(rest) => return Some(rest)
      None => ()
    }
  }
  None
}

///|
fn parse_tags(value : String) -> Array[String] {
  let normalized = value
    .replace_all(old="，", new=",")
    .replace_all(old="、", new=",")
    .replace_all(old=";", new=",")
    .replace_all(old="；", new=",")
  let tags : Array[String] = []
  for part in normalized.split(",") {
    let tag = trimmed(part.to_owned())
    if !tag.is_empty() && !tags.contains(tag) {
      tags.push(tag)
    }
  }
  tags
}

///|
fn make_entry(
  index : Int32,
  id : String,
  title : String,
  category : String,
  tags : Array[String],
  cover : String,
  body_lines : Array[String],
) -> Entry {
  let final_id = if trimmed(id).is_empty() {
    "P" + (index + 1).to_string()
  } else {
    trimmed(id)
  }
  {
    id: final_id,
    title: trimmed(title),
    category: trimmed(category),
    tags,
    cover: trimmed(cover),
    body: trimmed(body_lines.join("\n")),
  }
}

///|
/// Parse a plain-text prompt library.
///
/// Format (one entry; entries are separated by a line `===`, and a new
/// `## ` header also starts a new entry, so the separator is optional):
///
/// ```text
/// ## EX01 | Nine-second close-up
/// tags: portrait, close-up, 9s
/// category: video
/// cover: covers/EX01.webp
/// ---
/// Prompt body, may span lines and contain {{variables}}.
/// ===
/// ## Next title without an id
/// Body directly, no metadata and no `---` needed.
/// ```
///
/// Metadata keys accept `tags:` / `tag:` / `标签:` / `标签：`,
/// `category:` / `分类:` / `分类：` and `cover:` / `封面:` / `封面：`
/// (a cover image path or URL; optional, old libraries without it
/// parse unchanged with `cover == ""`).
/// Tag lists accept `, ， 、 ; ；`.
/// Text before the first header is ignored. Entries without an id get
/// an automatic id `P1`, `P2`, ... based on their position.
pub fn parse_library(text : String) -> Array[Entry] {
  let entries : Array[Entry] = []
  let mut started = false
  let mut in_body = false
  let mut id = ""
  let mut title = ""
  let mut category = ""
  let mut tags : Array[String] = []
  let mut cover = ""
  let mut body_lines : Array[String] = []
  for raw_line in split_lines(text) {
    let line = trimmed(raw_line)
    if line == "===" {
      if started {
        entries.push(
          make_entry(entries.length(), id, title, category, tags, cover, body_lines),
        )
      }
      started = false
      in_body = false
      id = ""
      title = ""
      category = ""
      tags = []
      cover = ""
      body_lines = []
    } else if line.has_prefix("## ") || line == "##" {
      if started {
        entries.push(
          make_entry(entries.length(), id, title, category, tags, cover, body_lines),
        )
      }
      let header = trimmed(line[2:].to_owned())
      match header.split_once("|") {
        Some((left, right)) => {
          id = trimmed(left.to_owned())
          title = trimmed(right.to_owned())
        }
        None => {
          id = ""
          title = header
        }
      }
      started = true
      in_body = false
      category = ""
      tags = []
      cover = ""
      body_lines = []
    } else if !started {
      // Preamble before the first entry: ignored.
      ()
    } else if !in_body && line == "---" {
      in_body = true
    } else if !in_body {
      match after_any_prefix(line, ["tags:", "tag:", "标签:", "标签："]) {
        Some(value) => tags = parse_tags(value)
        None =>
          match after_any_prefix(line, ["category:", "分类:", "分类："]) {
            Some(value) => category = trimmed(value)
            None =>
              match after_any_prefix(line, ["cover:", "封面:", "封面："]) {
                Some(value) => cover = trimmed(value)
                None =>
                  if !line.is_empty() {
                    in_body = true
                    body_lines.push(raw_line)
                  }
              }
          }
      }
    } else {
      body_lines.push(raw_line)
    }
  }
  if started {
    entries.push(
      make_entry(entries.length(), id, title, category, tags, cover, body_lines),
    )
  }
  entries
}

///|
/// Case-insensitive substring search over id, title, category, tags and
/// body. An empty query returns every entry.
pub fn search(entries : Array[Entry], query : String) -> Array[Entry] {
  let q = trimmed(query).to_lower()
  let result : Array[Entry] = []
  for entry in entries {
    if q.is_empty() {
      result.push(entry)
    } else {
      let haystack = (entry.id +
      " " +
      entry.title +
      " " +
      entry.category +
      " " +
      entry.tags.join(" ") +
      " " +
      entry.body).to_lower()
      if haystack.contains(q) {
        result.push(entry)
      }
    }
  }
  result
}

///|
/// Entries carrying exactly this tag (case-insensitive).
pub fn filter_by_tag(entries : Array[Entry], tag : String) -> Array[Entry] {
  let wanted = trimmed(tag).to_lower()
  let result : Array[Entry] = []
  for entry in entries {
    let mut hit = false
    for t in entry.tags {
      if t.to_lower() == wanted {
        hit = true
      }
    }
    if hit {
      result.push(entry)
    }
  }
  result
}

///|
/// Entries in exactly this category (case-insensitive).
pub fn filter_by_category(
  entries : Array[Entry],
  category : String,
) -> Array[Entry] {
  let wanted = trimmed(category).to_lower()
  let result : Array[Entry] = []
  for entry in entries {
    if entry.category.to_lower() == wanted {
      result.push(entry)
    }
  }
  result
}

///|
/// Entries that already have a cover image reference, in library order.
pub fn filter_with_cover(entries : Array[Entry]) -> Array[Entry] {
  let result : Array[Entry] = []
  for entry in entries {
    if !trimmed(entry.cover).is_empty() {
      result.push(entry)
    }
  }
  result
}

///|
/// Entries still missing a cover — the to-do list when adding covers
/// to a library (blocked or not-yet-made covers show up here).
pub fn filter_without_cover(entries : Array[Entry]) -> Array[Entry] {
  let result : Array[Entry] = []
  for entry in entries {
    if trimmed(entry.cover).is_empty() {
      result.push(entry)
    }
  }
  result
}

///|
/// Look an entry up by id (exact match).
pub fn find_by_id(entries : Array[Entry], id : String) -> Entry? {
  for entry in entries {
    if entry.id == id {
      return Some(entry)
    }
  }
  None
}

///|
/// Names of `{{variables}}` in a body, de-duplicated, in first-use order.
/// `{{ name }}` with spaces is accepted; an unclosed `{{` is ignored.
pub fn extract_variables(body : String) -> Array[String] {
  let names : Array[String] = []
  let mut rest = body
  while true {
    match rest.find("{{") {
      None => break
      Some(open) => {
        let after = rest[open + 2:].to_owned()
        match after.find("}}") {
          None => break
          Some(close) => {
            let name = trimmed(after[0:close].to_owned())
            if !name.is_empty() && !names.contains(name) {
              names.push(name)
            }
            rest = after[close + 2:].to_owned()
          }
        }
      }
    }
  }
  names
}

///|
/// Rewrite natural placeholders `【名称】` / `［名称］` (the way people
/// jot "fill this in" inside a prompt) into `{{名称}}`, so
/// `extract_variables` and `fill_template` can see them. Existing
/// `{{variables}}`, empty brackets and unclosed brackets are left
/// untouched, so normalising an already-normalised body is a no-op.
pub fn normalize_placeholders(body : String) -> String {
  let out = StringBuilder()
  let mut rest = body
  while true {
    // Earliest opening bracket of either kind.
    let mut open = -1
    let mut close_mark = ""
    match rest.find("【") {
      Some(i) => {
        open = i
        close_mark = "】"
      }
      None => ()
    }
    match rest.find("［") {
      Some(i) =>
        if open < 0 || i < open {
          open = i
          close_mark = "］"
        }
      None => ()
    }
    if open < 0 {
      out.write_string(rest)
      break
    }
    let after = rest[open + 1:].to_owned()
    match after.find(close_mark) {
      None => {
        out.write_string(rest)
        break
      }
      Some(close) => {
        let name = trimmed(after[0:close].to_owned())
        out.write_string(rest[0:open].to_owned())
        if name.is_empty() || name.contains("{{") {
          // Not a placeholder: keep the original bracket pair as-is.
          out.write_string(rest[open:open + 1 + close + 1].to_owned())
        } else {
          out.write_string("{{" + name + "}}")
        }
        rest = after[close + 1:].to_owned()
      }
    }
  }
  out.to_string()
}

///|
/// A copy of the library with every body run through
/// `normalize_placeholders`; ids, titles, tags, categories and covers
/// are unchanged, and the input array is untouched.
pub fn normalize_library(entries : Array[Entry]) -> Array[Entry] {
  let result : Array[Entry] = []
  for entry in entries {
    result.push({
      id: entry.id,
      title: entry.title,
      category: entry.category,
      tags: entry.tags,
      cover: entry.cover,
      body: normalize_placeholders(entry.body),
    })
  }
  result
}

///|
/// Replace every `{{variable}}` with its value from `values`.
/// Variables without a value keep their original placeholder and are
/// reported in `missing`, so a half-filled prompt is never silent.
pub fn fill_template(body : String, values : Map[String, String]) -> FillResult {
  let out = StringBuilder()
  let missing : Array[String] = []
  let mut rest = body
  while true {
    match rest.find("{{") {
      None => {
        out.write_string(rest)
        break
      }
      Some(open) => {
        let after = rest[open + 2:].to_owned()
        match after.find("}}") {
          None => {
            out.write_string(rest)
            break
          }
          Some(close) => {
            out.write_string(rest[0:open].to_owned())
            let name = trimmed(after[0:close].to_owned())
            match values.get(name) {
              Some(value) => out.write_string(value)
              None => {
                out.write_string("{{" + name + "}}")
                if !name.is_empty() && !missing.contains(name) {
                  missing.push(name)
                }
              }
            }
            rest = after[close + 2:].to_owned()
          }
        }
      }
    }
  }
  { text: out.to_string(), missing, }
}

///|
/// Drop later entries whose body repeats an earlier one (compared
/// trimmed and case-insensitively). Entries with an empty body are
/// compared by title instead, so distinct empty drafts survive.
pub fn dedupe(entries : Array[Entry]) -> Array[Entry] {
  let seen : Array[String] = []
  let result : Array[Entry] = []
  for entry in entries {
    let key = if trimmed(entry.body).is_empty() {
      "title:" + trimmed(entry.title).to_lower()
    } else {
      "body:" + trimmed(entry.body).to_lower()
    }
    if !seen.contains(key) {
      seen.push(key)
      result.push(entry)
    }
  }
  result
}

///|
/// Ids that occur more than once, each listed once, in repeat order.
pub fn duplicate_ids(entries : Array[Entry]) -> Array[String] {
  let seen : Array[String] = []
  let dups : Array[String] = []
  for entry in entries {
    if seen.contains(entry.id) {
      if !dups.contains(entry.id) {
        dups.push(entry.id)
      }
    } else {
      seen.push(entry.id)
    }
  }
  dups
}

///|
/// Human-readable problems with a library: empty title/body, no tags,
/// and duplicate ids. An empty result means the library is clean.
/// A missing cover is not a problem: covers are optional (use
/// `filter_without_cover` for that checklist instead).
pub fn validate(entries : Array[Entry]) -> Array[String] {
  let issues : Array[String] = []
  for entry in entries {
    if trimmed(entry.title).is_empty() {
      issues.push(entry.id + ": empty title")
    }
    if trimmed(entry.body).is_empty() {
      issues.push(entry.id + ": empty body")
    }
    if entry.tags.length() == 0 {
      issues.push(entry.id + ": no tags")
    }
  }
  for id in duplicate_ids(entries) {
    issues.push(id + ": duplicate id")
  }
  issues
}

///|
fn distinct_count(values : Array[String]) -> Int32 {
  let seen : Array[String] = []
  for value in values {
    let key = trimmed(value).to_lower()
    if !key.is_empty() && !seen.contains(key) {
      seen.push(key)
    }
  }
  seen.length()
}

///|
/// Totals for a library overview: entry/category/tag counts, total body
/// length (in UTF-16 code units, as MoonBit strings measure), how
/// many entries contain at least one `{{variable}}`, and how many
/// already have a cover (`with_cover`).
pub fn stats(entries : Array[Entry]) -> Stats {
  let categories : Array[String] = []
  let all_tags : Array[String] = []
  let mut total_body_chars = 0
  let mut with_variables = 0
  let mut with_cover = 0
  for entry in entries {
    categories.push(entry.category)
    for tag in entry.tags {
      all_tags.push(tag)
    }
    total_body_chars = total_body_chars + entry.body.length()
    if extract_variables(entry.body).length() > 0 {
      with_variables = with_variables + 1
    }
    if !trimmed(entry.cover).is_empty() {
      with_cover = with_cover + 1
    }
  }
  {
    total: entries.length(),
    categories: distinct_count(categories),
    tags: distinct_count(all_tags),
    total_body_chars,
    with_variables,
    with_cover,
  }
}

///|
/// A copy of the entries sorted by id; the input order is untouched.
pub fn sort_by_id(entries : Array[Entry]) -> Array[Entry] {
  let copy = entries.copy()
  // lexical_compare, not compare: MoonBit's Compare for String is
  // shortlex (shorter first), which would put "P3" before "EX01".
  copy.sort_by(fn(a, b) { a.id.lexical_compare(b.id) })
  copy
}

///|
/// A copy sorted by title (case-insensitive), ties broken by id.
pub fn sort_by_title(entries : Array[Entry]) -> Array[Entry] {
  let copy = entries.copy()
  copy.sort_by(fn(a, b) {
    let by_title = a.title.to_lower().lexical_compare(b.title.to_lower())
    if by_title != 0 {
      by_title
    } else {
      a.id.lexical_compare(b.id)
    }
  })
  copy
}

///|
/// Export back to the plain-text library format. Parsing the result
/// yields the same entries (round-trip), so this is also the save format.
pub fn export_markdown(entries : Array[Entry]) -> String {
  let out = StringBuilder()
  let mut first = true
  for entry in entries {
    if !first {
      out.write_string("\n===\n")
    }
    first = false
    out.write_string("## " + entry.id + " | " + entry.title + "\n")
    if entry.tags.length() > 0 {
      out.write_string("tags: " + entry.tags.join(", ") + "\n")
    }
    if !trimmed(entry.category).is_empty() {
      out.write_string("category: " + entry.category + "\n")
    }
    if !trimmed(entry.cover).is_empty() {
      out.write_string("cover: " + entry.cover + "\n")
    }
    out.write_string("---\n")
    out.write_string(entry.body)
    out.write_string("\n")
  }
  out.to_string()
}

///|
/// Escape a string for inclusion inside a JSON string literal.
pub fn json_escape(s : String) -> String {
  let out = StringBuilder()
  for c in s {
    match c {
      '"' => out.write_string("\\\"")
      '\\' => out.write_string("\\\\")
      '\n' => out.write_string("\\n")
      '\r' => out.write_string("\\r")
      '\t' => out.write_string("\\t")
      _ => out.write_char(c)
    }
  }
  out.to_string()
}

///|
/// Export as a JSON array of objects with
/// id/title/category/cover/tags/body,
/// ready to feed a web page or another tool.
pub fn export_json(entries : Array[Entry]) -> String {
  let out = StringBuilder()
  out.write_string("[\n")
  let mut index = 0
  for entry in entries {
    if index > 0 {
      out.write_string(",\n")
    }
    index = index + 1
    out.write_string("  {\"id\": \"" + json_escape(entry.id) + "\"")
    out.write_string(", \"title\": \"" + json_escape(entry.title) + "\"")
    out.write_string(", \"category\": \"" + json_escape(entry.category) + "\"")
    out.write_string(", \"cover\": \"" + json_escape(entry.cover) + "\"")
    out.write_string(", \"tags\": [")
    let mut tag_index = 0
    for tag in entry.tags {
      if tag_index > 0 {
        out.write_string(", ")
      }
      tag_index = tag_index + 1
      out.write_string("\"" + json_escape(tag) + "\"")
    }
    out.write_string("], \"body\": \"" + json_escape(entry.body) + "\"}")
  }
  out.write_string("\n]\n")
  out.to_string()
}
