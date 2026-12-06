import Std

inductive Operation where
  | app (n : Nat) : Operation
  | mult (n : Nat) : Operation
  | div (n : Nat) : Operation
  | replace (n : Nat) (m : Nat) : Operation
  | oct : Operation
  | bksp : Operation

def Operation.toString : Operation → String
  | .app n       => s!"app({n})"
  | .mult n      => s!"mult({n})"
  | .div n       => s!"div({n})"
  | .replace n m => s!"replace({n}, {m})"
  | .oct         => "oct"
  | .bksp        => "bksp"

instance : ToString Operation where
  toString := Operation.toString


def replace_rec (n m x : Nat) : Nat :=
  (if x%10 == n then m else x%10)
   + if x < 10 then 0 else 10 * (replace_rec n m (x/10))

def oct_rec (x : Nat) : Nat :=
  if x == 0 then 0
  else
    x % 8 + 10 * (oct_rec (x/8))

  termination_by x decreasing_by grind

def Operation.apply : Operation → Nat → Nat
  | .app n, x => n + x * 10
  | .mult n, x => n * x
  | .div n, x => x / n
  | replace n m, x => replace_rec n m x
  | oct, x => oct_rec x
  | bksp, x => x / 10


partial def inp (stdin : IO.FS.Stream): IO (List Operation) := do
  let line ← stdin.getLine
  return List.map (λ s =>
      have sl := s.toList
      if s == "[oct]" then Operation.oct
      else if s == "[bksp]" then Operation.bksp
      else if sl[1]! == '*' then Operation.mult (sl[2]!.toNat - '0'.toNat)
      else if sl[1]! == '/' then Operation.div (sl[2]!.toNat - '0'.toNat)
      else if sl[2]! == '-' then Operation.replace (sl[1]!.toNat - '0'.toNat) (sl[4]!.toNat - '0'.toNat)
      else if sl[1]!.isDigit then Operation.app (sl[1]!.toNat - '0'.toNat)
      else Operation.bksp
  ) line.trimAscii.toString.splitOn


def solve_rec (ops : List Operation) (x : Nat) (d : Nat) (reach : Std.HashSet Nat) : (Std.HashSet Nat) :=
  (if d == 0 then reach
  else List.foldl (λ set op => solve_rec ops (op.apply x) (d-1) set) reach ops
  ).insert x
  termination_by d decreasing_by grind

def solve (ops : List Operation) : Nat:=
  List.sum (solve_rec ops 0 3 {}).toList


def main : IO Unit := do
  let stdin ← IO.getStdin
  let stdout ← IO.getStdout

  let input <- inp stdin
  stdout.putStrLn s!"{input}"

  let res := (solve input)
  stdout.putStrLn s!"{res}"
