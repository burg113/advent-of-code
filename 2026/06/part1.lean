
partial def fixpoint {α : Type u} [DecidableEq α] (f : α -> α) (x : α): α :=
  if f x == x then x
  else fixpoint f (f x)

def intersec (l1 l2 : List Nat) := List.filter (λ x => l2.contains x) l1

def fill (edges : Array (List Nat)) (grid : List (List Nat)) (y : Nat) : (List (List Nat)):=
  let x := grid[y]!.length
  let canidates := if x> 0 && y > 0 && grid[y-1]!.length > x then
      intersec (edges[grid[y]![x-1]!]!) (edges[grid[y-1]![x]!]!)
    else if x > 0 then edges[grid[y]![x-1]!]! else edges[grid[y-1]![x]!]!
  let options := List.foldl (λ can (cx,cy) =>
    if grid.length > cy && grid[cy]!.length > cx then (can.erase (grid[cy]![cx]!)) else can
  ) canidates ((List.range' (x-2) 4).flatMap (λ cx => (List.range' (y-2) 4).map (λ cy => (cx,cy))) )

  let ans := if options.length == 1 then grid.set y (grid[y]! ++ [options[0]!]) else grid
  if ans[ans.length-1]!.length > 0 then ans ++ [[]] else ans

def extendGrid (edges : Array (List Nat)) (grid : List (List Nat)) : (List (List Nat)) :=
  let n := grid.length
  let maxN := Nat.sqrt (List.foldl (λ x lst => if lst.isEmpty then x else x+1) 0 (Array.toList edges))
  List.foldl (λ g i => if g[i]!.length == maxN then g else fill edges g i) grid (List.range n)


def grid (edges : Array (List Nat)) : List (List Nat) :=
  let corner := Array.findIdx (λ l => l.length == 2) edges
  List.dropLast (fixpoint (extendGrid edges) [[corner,edges[corner]![0]!],[edges[corner]![1]!], []])



def solve (inp : List (List Nat)) : Nat :=
  let res := grid (List.toArray inp)
  let n := res.length
  1 + res[n/2]![n/2]!


partial def inp (stdin : IO.FS.Stream): IO (List (List Nat)) := do
  let line ← stdin.getLine
  if line.isEmpty then
    return []
  else
    let rest ← inp stdin
    let x := line.trimAscii.toString.splitOn "-"
    let u := (x[0]!.toNat!) - 1
    let vs := List.map (λ x => x-1) (List.map String.toNat! (x[1]!.splitOn ","))
    let ma : Nat := List.max (u :: vs) (by grind) + 1
    let restPadded := rest ++ (List.replicate (ma - rest.length) [])
    return List.foldl (λ edges v => (edges.set v (u :: edges[v]!)).set u (v :: edges[u]!)) restPadded vs


def main : IO Unit := do
  let stdin ← IO.getStdin
  let stdout ← IO.getStdout

  let input <- inp stdin
  -- let g := grid (Array.mk input)
  -- stdout.putStrLn s!"{input}"
  -- stdout.putStrLn s!""
  -- stdout.putStrLn s!"{g}"

  let res := solve input
  stdout.putStrLn s!"{res}"
