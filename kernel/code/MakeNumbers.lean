import Lean
open Lean

/-! A module of safe natural-number literals. No theorems are emitted. -/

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
  let [op,moduleName,file,ps,countStr] := args | throw <| IO.userError "command module filename pageKB pages"
  let d := ps.toNat!
  let count := countStr.toNat!
  unless 1 ≤ count && count ≤ 512 && d ≤ 16384 && d > 0 && moduleName.toList.all (fun c => c.isAlphanum) do
    throw <| IO.userError "invalid size or module"
  initSearchPath (← findSysroot)
  let t ← IO.monoMsNow
  let nm := Name.mkSimple moduleName
  let pageSize := 1024*d
  let depth := (pageSize / 4096 - 1).log2 + 1
  let mut env ← if op == "write" then importModules #[{module := `Init}] {} (trustLevel := 0)
    else importModules #[{module := nm}] {} (trustLevel := 0)
  if op == "write" then env := env.setMainModule nm
  let handle ← IO.FS.Handle.mk file .read
  for j in [0:count] do
    let cname := nm.append (Name.mkSimple s!"v{j}")
    let blob ← handle.read pageSize.toUSize
    unless blob.size == pageSize && blob.size ≤ 4096 <<< depth do throw <| IO.userError "bad page"
    if op == "write" then
      let decl : Declaration := .defnDecl {
        name := cname
        levelParams := []
        type := mkConst ``Nat
        value := mkRawNatLit (combine blob 0 depth)
        hints := .regular 1
        safety := .safe
      }
      let .ok out := env.addDeclCore 0 8192 decl none (doCheck := true)
        | throw <| IO.userError "kernel rejected numeric declaration"
      env := out
    else if op == "check" then
      let some (.defnInfo x) := env.find? cname | throw <| IO.userError "missing value"
      unless x.type == mkConst ``Nat && x.safety == .safe do throw <| IO.userError "bad declaration"
      let .lit (.natVal n) := x.value | throw <| IO.userError "expected numeric literal"
      unless checkBlob n blob 0 depth do throw <| IO.userError "readback mismatch"
    else throw <| IO.userError "choose write or check"
  if (← handle.read 1).size != 0 then throw <| IO.userError "trailing data"
  if op == "write" then writeModule env (moduleName ++ ".olean")
  IO.println s!"{op} {moduleName} pages {count} bytes {pageSize*count} ms {(← IO.monoMsNow)-t}"
