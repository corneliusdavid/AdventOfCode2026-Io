# Day 7, Part 1 — paste your puzzle input between the triple quotes below
input := """
A is at 10606,13707
B is +17,-161 from A
C is -91,+60 from D
E is at 10379,13888
G is +0,-0 from H
SHOVEL is between F and C
F is at 9960,13817
D is between E and B
"""

lines := input split("\n") map(strip) select(size > 0)

# A location "record"
Loc := Object clone do(
  newSlot("x", 0)
  newSlot("y", 0)
  asString := method("#{x},#{y}" interpolate)
)
newLoc := method(ax, ay, Loc clone setX(ax) setY(ay))

# Delphi's "div 2": halve and drop the fraction (toward zero)
divTwo := method(n, q := n / 2; if(q < 0, q ceil, q floor))

# "A is at 10606,13707" -> a new Loc
parseExactLocation := method(line,
  c := line split(" ") at(3) split(",")
  newLoc(c at(0) asNumber, c at(1) asNumber)
)

# "D is between E and B" -> list("E", "B")   (two results, so return a list)
parseBetweenLocations := method(line,
  w := line split(" ")
  list(w at(3), w at(5))
)

# "B is +17,-161 from A" -> list(17, -161, "A")
parseRelativeCoords := method(line,
  w := line split(" ")
  d := w at(2) split(",")
  list(d at(0) asNumber, d at(1) asNumber, w at(4))
)

halfWayBetween := method(a, b,
  newLoc(divTwo(a x + b x), divTwo(a y + b y))
)

locationOf := method(locName,
  line := lines detect(l, l split(" ") first == locName)
  if(line isNil, Exception raise("No clue says where #{locName} is" interpolate))

  result := nil
  if(line containsSeq(" is at ")) then(
    result = parseExactLocation(line)
    writeln("Location #{locName} is at #{result}" interpolate)
  ) elseif(line containsSeq(" between ")) then(
    names := parseBetweenLocations(line)
    result = halfWayBetween(locationOf(names at(0)), locationOf(names at(1)))
    writeln("Location #{locName} is at #{result} (between #{names at(0)} and #{names at(1)})" interpolate)
  ) elseif(line containsSeq(" from ")) then(
    rel := parseRelativeCoords(line)
    base := locationOf(rel at(2))
    result = newLoc(base x + rel at(0), base y + rel at(1))
    writeln("Location #{locName} is at #{result} (relative to #{rel at(2)})" interpolate)
  ) else(
    Exception raise("UNKNOWN LINE: " .. line)
  )
  result    # last expression = return value
)

writeln("Answer: ", locationOf("SHOVEL"))