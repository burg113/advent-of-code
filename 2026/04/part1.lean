def hasPeriod (s : String) (n : Nat) : Bool :=
  match List.foldl
    (λ opt c =>
      match opt with
      | some (rem, l) =>
        if c == '?' then ((rem+1)%n,l)
        else if l[rem]! == c || l[rem]! == '?' then ((rem+1)%n,l.set rem c)
        else none
      | none => none)
    ((0, List.replicate n '?') : Option (Nat × (List Char))) s.toList with
  | some _ => true
  | none => false

def period (s : String) : Nat :=
  match List.find? (hasPeriod s) (List.range' 1 s.length) with
  | some x => x
  | none => s.length

def solve (input : (List String)): Nat :=
  List.sum (List.map period input)


partial def inp (stdin : IO.FS.Stream): IO (List String) := do
  let line ← stdin.getLine
  if line.isEmpty then
    return []
  else
    let rest ← inp stdin
    return line.trimAscii.toString :: rest


def main : IO Unit := do
  let stdin ← IO.getStdin
  let stdout ← IO.getStdout

  let input <- inp stdin
  let res := (solve input)
  stdout.putStrLn s!"{res}"
