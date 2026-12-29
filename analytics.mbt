// PromptKit analytics — library-wide views over a parsed prompt library:
// multi-term AND search, tag/category frequency tables, and a variable
// index. Same design rules as promptkit.mbt: pure MoonBit, zero
// dependencies, no input mutation, case-insensitive matching.
//
// Author: San's
// License: MIT

///|
/// One row of a frequency table: a tag or category name and how many
/// entries carry it.
#derive(Eq, Debug)
pub(all) struct Count {
  name : String
  count : Int32
}

///|
/// Multi-term AND search: every space-separated term must match
/// (case-insensitive substring over id/title/category/tags/body, as in
/// `search`). `search_all(entries, "night 汽车")` keeps only entries
/// matching both terms, which is how a 200+ entry library is actually
/// narrowed down. An empty query returns every entry.
pub fn search_all(entries : Array[Entry], query : String) -> Array[Entry] {
  let mut result = entries
  for term in query.split(" ") {
    let wanted = trimmed(term.to_owned())
    if !wanted.is_empty() {
      result = search(result, wanted)
    }
  }
  result
}

///|
fn count_values(values : Array[String]) -> Array[Count] {
  // Distinct names, first-seen spelling kept, compared case-insensitively.
  let names : Array[String] = []
  for value in values {
    let name = trimmed(value)
    if !name.is_empty() {
      let mut seen = false
      for existing in names {
        if existing.to_lower() == name.to_lower() {
          seen = true
        }
      }
      if !seen {
        names.push(name)
      }
    }
  }
  let counts : Array[Count] = []
  for name in names {
    let mut total = 0
    for value in values {
      if trimmed(value).to_lower() == name.to_lower() {
        total = total + 1
      }
    }
    counts.push({ name, count: total })
  }
  // Most-used first; ties broken by name in true lexical order (see the
  // shortlex note on sort_by_id in promptkit.mbt).
  counts.sort_by(fn(a, b) {
    if a.count != b.count {
      b.count - a.count
    } else {
      a.name.lexical_compare(b.name)
    }
  })
  counts
}

///|
/// How many entries carry each tag, most-used first. This is the table
/// behind a tag cloud / filter sidebar in a prompt-library UI.
pub fn tag_counts(entries : Array[Entry]) -> Array[Count] {
  let values : Array[String] = []
  for entry in entries {
    for tag in entry.tags {
      values.push(tag)
    }
  }
  count_values(values)
}

///|
/// How many entries sit in each category, most-used first.
/// Entries without a category are not counted.
pub fn category_counts(entries : Array[Entry]) -> Array[Count] {
  let values : Array[String] = []
  for entry in entries {
    values.push(entry.category)
  }
  count_values(values)
}

///|
/// Every `{{variable}}` name used anywhere in the library,
/// de-duplicated and sorted. Filling these names once renders the
/// whole library for one character / car / scene.
pub fn variable_names(entries : Array[Entry]) -> Array[String] {
  let names : Array[String] = []
  for entry in entries {
    for name in extract_variables(entry.body) {
      if !names.contains(name) {
        names.push(name)
      }
    }
  }
  names.sort_by(fn(a, b) { a.lexical_compare(b) })
  names
}

///|
/// Entries whose body contains at least one `{{variable}}`
/// (the reusable templates), in library order.
pub fn entries_with_variables(entries : Array[Entry]) -> Array[Entry] {
  let result : Array[Entry] = []
  for entry in entries {
    if extract_variables(entry.body).length() > 0 {
      result.push(entry)
    }
  }
  result
}

///|
/// Entries with no `{{variable}}` (ready to use as-is), in library order.
pub fn entries_without_variables(entries : Array[Entry]) -> Array[Entry] {
  let result : Array[Entry] = []
  for entry in entries {
    if extract_variables(entry.body).length() == 0 {
      result.push(entry)
    }
  }
  result
}
