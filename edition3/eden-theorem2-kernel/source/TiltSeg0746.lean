import TiltDB
import TiltImport
import Zone0373
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0746

private noncomputable def pk2984 : Packet EdenMoment.prices 2984 Bundle0373.v0 :=
  witness% EdenMoment.prices 2984 Zone373.valid0 Bundle0373.v0
private theorem check2984 : test 2984 Bundle0373.v0 (EdenMoment.prices 2984) pk2984.result = true := by decide +kernel
theorem ok2984 : Done EdenMoment.prices 2984 := ⟨Bundle0373.v0,pk2984,check2984⟩

private noncomputable def pk2985 : Packet EdenMoment.prices 2985 Bundle0373.v1 :=
  witness% EdenMoment.prices 2985 Zone373.valid1 Bundle0373.v1
private theorem check2985 : test 2985 Bundle0373.v1 (EdenMoment.prices 2985) pk2985.result = true := by decide +kernel
theorem ok2985 : Done EdenMoment.prices 2985 := ⟨Bundle0373.v1,pk2985,check2985⟩

private noncomputable def pk2986 : Packet EdenMoment.prices 2986 Bundle0373.v2 :=
  witness% EdenMoment.prices 2986 Zone373.valid2 Bundle0373.v2
private theorem check2986 : test 2986 Bundle0373.v2 (EdenMoment.prices 2986) pk2986.result = true := by decide +kernel
theorem ok2986 : Done EdenMoment.prices 2986 := ⟨Bundle0373.v2,pk2986,check2986⟩

private noncomputable def pk2987 : Packet EdenMoment.prices 2987 Bundle0373.v3 :=
  witness% EdenMoment.prices 2987 Zone373.valid3 Bundle0373.v3
private theorem check2987 : test 2987 Bundle0373.v3 (EdenMoment.prices 2987) pk2987.result = true := by decide +kernel
theorem ok2987 : Done EdenMoment.prices 2987 := ⟨Bundle0373.v3,pk2987,check2987⟩
theorem ready : Complete prices 2984 2988 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2984) (EdenMoment.single ok2985)) (EdenMoment.merge (EdenMoment.single ok2986) (EdenMoment.single ok2987)))
end TiltSeg0746
#print axioms TiltSeg0746.ready
