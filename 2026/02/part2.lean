def conv (c : Char) : Nat :=
  if c == 'r' then 6
  else if c == 'o' then 1
  else if c == 'y' then 2
  else if c == 'g' then 3
  else if c == 'b' then 4
  else if c == 'v' then 5
  else 0


def solve (input : String): Nat :=
  let l := List.map conv (input.trimAscii.toString.toList)
  let mi := List.foldl min 6 l
  l.length * 6 - (6 - mi)


def main : IO Unit := do
  let stdin ← IO.getStdin
  let stdout ← IO.getStdout

  let str <- stdin.getLine
  let res := (solve str)
  stdout.putStrLn s!"{res}"
