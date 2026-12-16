# Day 3, Part 1 — paste your puzzle input between the triple quotes below
input := """
#####
#####
#####
#####
#####
"""

treeGrid := input split("\n") map(strip) select(size > 0)

TREE := "#" at(0)

# is there a square with the upper-left at x,y with the given size?
isSquare := method(x, y, sz,
  (treeGrid at(y) at(x) == TREE) and
  (treeGrid at(y) at(x + sz) == TREE) and
  (treeGrid at(y + sz) at(x) == TREE) and
  (treeGrid at(y + sz) at(x + sz) == TREE)
)

squares := 0
for(y, 0, treeGrid size - 1,
  row := treeGrid at(y)
  linesLeft := treeGrid size - y - 1
  for(x, 0, row size - 1,
    colsLeft := row size - x - 1
    for(sz, 1, linesLeft min(colsLeft),
      if(isSquare(x, y, sz),
        squares = squares + 1
        writeln("Found a square set of trees at ", x + 1, ",", y + 1, " - ", x + 1 + sz, ",", y + 1 + sz)
      )
    )
  )
)

writeln("Answer: ", squares)