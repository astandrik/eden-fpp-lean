import Lean
import ArticleRim7
open Lean Elab Command
set_option autoImplicit false
set_option maxHeartbeats 0

private def footprint (v : Expr) : String :=
  String.intercalate "," (v.getUsedConstants.toList.map (fun n => n.toString) |>.mergeSort)

private def profileOf (first second : ConstantInfo) : String :=
  let ty := first.type == second.type
  let names := first.levelParams == second.levelParams
  let both := first.isTheorem && second.isTheorem
  let strict := Expr.equal first.type second.type
  match first.value? (allowOpaque := true), second.value? (allowOpaque := true) with
  | some x, some y =>
    let refs := footprint x == footprint y
    String.intercalate " " [toString ty,toString names,toString both,toString strict,
      toString (x == y),toString (Expr.equal x y),toString refs]
  | _, _ => "unavailable"

/-- Read the actual module data, including overshadowed copies of generated equations. -/
elab "#inspectOrigins " inp:str out:str : command => do
  let env ← getEnv
  let mut keep : NameSet := {}
  for row in (← IO.FS.readFile inp.getString).splitOn "\n" do
    unless row.isEmpty do keep := keep.insert row.toName
  let mods := env.header.moduleNames
  let arr := env.header.moduleData
  unless mods.size == arr.size do throwError "incomplete module catalogue"
  let handle ← IO.FS.Handle.mk out.getString .write
  let mut found := 0
  let mut aliases := 0
  let mut total := 0
  for k in [:arr.size] do
    let mod := mods[k]!
    unless keep.contains mod do continue
    let md := arr[k]!
    found := found+1
    total := total + md.constants.size
    unless md.constNames.size == md.constants.size do throwError "catalogue mismatch: {mod}"
    let uses := (md.imports.map fun dep => dep.module).filter (fun u => keep.contains u)
    handle.putStrLn (String.intercalate "\t" (["module",toString mod,toString md.constants.size] ++
      (uses.toList.map fun u => u.toString)))
    for name in md.constNames, decl in md.constants do
      let some idx := env.getModuleIdxFor? name | throwError "unknown owner {name}"
      if idx.toNat == k then continue
      let src := arr[idx.toNat]!
      let some pos := src.constNames.findIdx? (fun x => x == name) | throwError "missing first {name}"
      let peer := src.constants[pos]!
      let some chosen := env.find? name | throwError "unknown constant {name}"
      unless name == decl.name && name == peer.name do throwError "inconsistent name"
      aliases := aliases+1
      handle.putStrLn (String.intercalate "\t" ["duplicate",name.toString,mods[idx.toNat]!.toString,
        mod.toString,profileOf peer decl,profileOf peer chosen, profileOf chosen decl])
  handle.flush
  IO.println s!"Scanned {found} modules, {total} declarations, {aliases} additional copies."

#inspectOrigins "project.txt" "origins.tsv"
