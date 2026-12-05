import Std

def increment (x : Nat) (map : Std.HashMap Nat Nat) : Std.HashMap Nat Nat :=
  have cnt := map.get? x
  match cnt with
  | none => map.insert x 1
  | some val => (map.erase x).insert x (val + 1)


def cnts (input : List Nat) : Std.HashMap Nat Nat :=
  match input with
  | [] => {}
  | x :: rest => increment x (cnts rest)

def solve (input : List Nat): Nat :=
  have sortedPairs :=  List.mergeSort (cnts input).toList (λ (y,x) (y2,x2)=> !(x < x2 || (x == x2 && y < y2)))
  List.prod (List.map (λ (k,_) => k) (List.take 3 sortedPairs))



partial def inp (stdin : IO.FS.Stream): IO (List Nat) := do
  let line ← stdin.getLine
  if line.isEmpty then
    return []
  else
    let a := line.trimAscii.toNat?
    match a with
    | none =>
      throw (IO.userError s!"line not int: {line}" )
    | some x =>
      let rest ← inp stdin
      return x :: rest



def main : IO Unit := do
  let stdin ← IO.getStdin
  let stdout ← IO.getStdout

  let lst <- inp stdin
  have res := (solve lst)
  stdout.putStrLn s!"{res}"
