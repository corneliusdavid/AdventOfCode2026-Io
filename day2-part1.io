# Day 2, Part 1 — paste the program line between the triple quotes below
input := """
PASTE YOUR INPUT HERE
"""

prog := input split("\n") map(strip) select(size > 0) first
writeln("Program: [", prog, "]")

waypoints := list("r", "o", "y", "g", "b", "v")

# Steps forward around the loop; same waypoint (or an unknown letter) = a full lap
distToNext := method(curr, next,
  c := waypoints indexOf(curr)
  n := waypoints indexOf(next)
  d := if(c isNil or n isNil, 0, n - c)
  if(d <= 0, d + waypoints size, d)
)

total := 0
curr := "r"
prog foreach(code,
  next := code asCharacter
  d := distToNext(curr, next)
  writeln("Distance to ", next, ": ", d)
  total = total + d
  curr = next
)

writeln("Answer: ", total)