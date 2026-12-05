def conv (c : Char) : Nat :=
  if c == 'r' then 0
  else if c == 'o' then 1
  else if c == 'y' then 2
  else if c == 'g' then 3
  else if c == 'b' then 4
  else if c == 'v' then 5
  else 0

def rec (l : List Char) (n : Nat) : Nat :=
  match l with
  | [] => n
  | x::l2 =>
    let cong := conv x
    rec l2 (n + 1 + ((5 + cong) - n%6)% 6 )

def solve (input : String): Nat :=
  rec input.trimAscii.toString.toList 0


def main : IO Unit := do
  let stdin ← IO.getStdin
  let stdout ← IO.getStdout

  let str <- stdin.getLine
  let res := (solve str)
  stdout.putStrLn s!"{res}"
