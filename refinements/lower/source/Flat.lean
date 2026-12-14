import Lean
open Lean

/-! Materialize closed numeric definitions. Only two constructors and raw natural
literals occur in the value given to the kernel. No proof declarations are generated. -/

def packSmall (b : ByteArray) (i : Nat) : Nat := Id.run do
  let mut val := 0
  for j in [0:7] do
    let pos := i+6-j
    let byte := if h : pos < b.size then (b.get pos h).toNat else 0
    val := val*256 + byte
  return val

def packBytes (b : ByteArray) (i : Nat) : Nat → Nat
  | 0 => packSmall b i
  | d+1 =>
    let n := 7 <<< d
    let a := packBytes b i d
    let c := packBytes b (i+n) d
    a + (c <<< (8*n))

def number (b : ByteArray) (i : Nat) : Nat :=
  (packBytes b i 10) % (1 <<< 32768)

def combine (b : ByteArray) (i : Nat) : Nat → Nat
  | 0 => number b i
  | d+1 =>
    let step := 4096 <<< d
    if i+step ≥ b.size then combine b i d
    else combine b i d ||| (combine b (i+step) d <<< (8*step))

def checkBlob (x : Nat) (b : ByteArray) (i : Nat) : Nat → Bool
  | 0 =>
    if i ≥ b.size then x == 0 else Id.run do
    let mut r := x
    for j in [0:586] do
      let mut w := r % 72057594037927936
      for k in [0:7] do
        if j*7+k < 4096 then
          let q := i+j*7+k
          let t := if h : q < b.size then b.get q h else 0
          if w.toUInt8 != t then return false
        w := w >>> 8
      r := r >>> 56
    return r == 0 && x < 1 <<< 32768
  | d+1 =>
    let step := 4096 <<< d
    if i+step ≥ b.size then checkBlob x b i d
    else checkBlob (x &&& ((1 <<< (8*step))-1)) b i d &&
         checkBlob (x >>> (8*step)) b (i+step) d

def main (args : List String) : IO Unit := do
  let [op,name,path,ds] := args | throw <| IO.userError "command module filename depth"
  unless name.startsWith "Num" && name.toList.all (fun c => c.isAlphanum) do throw <| IO.userError "invalid name"
  let d := ds.toNat!
  unless d ≤ 17 do throw <| IO.userError "oversize"
  initSearchPath (← findSysroot)
  let t ← IO.monoMsNow
  let nm := Name.mkSimple name
  let tail := (name.drop 3).toString
  let field := Name.mkSimple (if tail.startsWith "R" then tail else tail.decapitalize)
  let cname := (`LatticeNums).append field
  let blob ← IO.FS.readBinFile path
  unless blob.size > 0 && blob.size ≤ 4096 <<< d do throw <| IO.userError "invalid size"
  if op == "write" then
    let env ← importModules #[{module := `Init}] {} (trustLevel := 0)
    let decl : Declaration := .defnDecl {
      name := cname
      levelParams := []
      type := mkConst ``Nat
      value := mkRawNatLit (combine blob 0 d)
      hints := .regular 1
      safety := .safe
    }
    let .ok out := (env.setMainModule nm).addDeclCore 0 8192 decl none (doCheck := true)
      | throw <| IO.userError "kernel rejected numeric declaration"
    writeModule out (name ++ ".olean")
  else if op == "check" then
    let env ← importModules #[{module := nm}] {} (trustLevel := 0)
    let some (.defnInfo x) := env.find? cname | throw <| IO.userError "missing value"
    unless x.type == mkConst ``Nat && x.safety == .safe do throw <| IO.userError "bad declaration"
    let .lit (.natVal n) := x.value | throw <| IO.userError "literal required"
    unless checkBlob n blob 0 d do throw <| IO.userError "literal and source bytes differ"
  else throw <| IO.userError "choose write or check"
  let endTime ← IO.monoMsNow
  IO.println s!"{op} {name} depth {d} bytes {blob.size} ms {endTime-t}"
