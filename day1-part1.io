# Day 1, Part 1 — paste your puzzle input between the triple quotes below
input := """
PASTE YOUR INPUT HERE
"""

lines := input split(",", "\n") map(strip) select(size > 0)

# Count occurrences (Io Map keys are strings, so normalise via asNumber)
counts := Map clone
lines foreach(line,
  key := line asNumber asString
  counts atPut(key, (counts at(key) ifNilEval(0)) + 1)
)
writeln("Number of unique numbers: ", counts size, " out of ", lines size, " lines")

# [id, count] pairs, ordered by count desc, then id asc (same as the SQL)
pairs := counts keys map(k, list(k asNumber, counts at(k)))
sorted := pairs sortBy(block(a, b,
  if(a at(1) == b at(1), a at(0) < b at(0), a at(1) > b at(1))
))

sorted foreach(p, writeln("Found ", p at(1), " instances of ", p at(0)))

if(sorted size < 3, Exception raise("The list doesn't have at least 3 IDs"))

top := sorted slice(0, 3)
writeln("Top Three IDs: ", top map(p, p at(0) asString .. "(" .. p at(1) asString .. ")") join(" "))

product := top map(p, p at(0)) reduce(a, b, a * b)
writeln("Answer: ", product asString(0, 0))