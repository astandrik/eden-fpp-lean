import TiltDB
import TiltImport
import Zone0623
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1246

private noncomputable def pk4984 : Packet EdenMoment.prices 4984 Bundle0623.v0 :=
  witness% EdenMoment.prices 4984 Zone623.valid0 Bundle0623.v0
private theorem check4984 : test 4984 Bundle0623.v0 (EdenMoment.prices 4984) pk4984.result = true := by decide +kernel
theorem ok4984 : Done EdenMoment.prices 4984 := ⟨Bundle0623.v0,pk4984,check4984⟩

private noncomputable def pk4985 : Packet EdenMoment.prices 4985 Bundle0623.v1 :=
  witness% EdenMoment.prices 4985 Zone623.valid1 Bundle0623.v1
private theorem check4985 : test 4985 Bundle0623.v1 (EdenMoment.prices 4985) pk4985.result = true := by decide +kernel
theorem ok4985 : Done EdenMoment.prices 4985 := ⟨Bundle0623.v1,pk4985,check4985⟩

private noncomputable def pk4986 : Packet EdenMoment.prices 4986 Bundle0623.v2 :=
  witness% EdenMoment.prices 4986 Zone623.valid2 Bundle0623.v2
private theorem check4986 : test 4986 Bundle0623.v2 (EdenMoment.prices 4986) pk4986.result = true := by decide +kernel
theorem ok4986 : Done EdenMoment.prices 4986 := ⟨Bundle0623.v2,pk4986,check4986⟩

private noncomputable def pk4987 : Packet EdenMoment.prices 4987 Bundle0623.v3 :=
  witness% EdenMoment.prices 4987 Zone623.valid3 Bundle0623.v3
private theorem check4987 : test 4987 Bundle0623.v3 (EdenMoment.prices 4987) pk4987.result = true := by decide +kernel
theorem ok4987 : Done EdenMoment.prices 4987 := ⟨Bundle0623.v3,pk4987,check4987⟩
theorem ready : Complete prices 4984 4988 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4984) (EdenMoment.single ok4985)) (EdenMoment.merge (EdenMoment.single ok4986) (EdenMoment.single ok4987)))
end TiltSeg1246
#print axioms TiltSeg1246.ready
