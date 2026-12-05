import Std

def solve (a : Array (Array Bool)): Nat :=
  let n := a.size
  List.foldl (λ (r:Nat) (x:Bool)=> if x then r+1 else r) 0
  (List.flatMap
      (λ x => List.flatMap
        (λ y => List.map (
          λ s =>  x+s < n && y+s < n
              && a[x]![y]! && a[x+s]![y]! && a[x]![y+s]! && a[x+s]![y+s]!
        ) (List.range' 1 (n-1)))
        (List.range n)
      )
      (List.range n)
    )



partial def inprec (stdin : IO.FS.Stream): IO (List (Array Bool)) := do
  let line ← stdin.getLine
  if line.isEmpty then
    return []
  else
    let rest ← inprec stdin
    return Array.mk (List.map (λ x => (x == '#')) (line.trimAscii.toString.toList)) :: rest

partial def inp (stdin : IO.FS.Stream): IO (Array (Array Bool)) := do
  let l <- inprec stdin
  return Array.mk l

def main : IO Unit := do
  let stdin ← IO.getStdin
  let stdout ← IO.getStdout

  let a <- inp stdin
  have res := (solve a)
  stdout.putStrLn s!"{res}"
