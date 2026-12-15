import TiltDB
import TiltImport
import Zone0371
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0742

private noncomputable def pk2968 : Packet EdenMoment.prices 2968 Bundle0371.v0 :=
  witness% EdenMoment.prices 2968 Zone371.valid0 Bundle0371.v0
private theorem check2968 : test 2968 Bundle0371.v0 (EdenMoment.prices 2968) pk2968.result = true := by decide +kernel
theorem ok2968 : Done EdenMoment.prices 2968 := ⟨Bundle0371.v0,pk2968,check2968⟩

private noncomputable def pk2969 : Packet EdenMoment.prices 2969 Bundle0371.v1 :=
  witness% EdenMoment.prices 2969 Zone371.valid1 Bundle0371.v1
private theorem check2969 : test 2969 Bundle0371.v1 (EdenMoment.prices 2969) pk2969.result = true := by decide +kernel
theorem ok2969 : Done EdenMoment.prices 2969 := ⟨Bundle0371.v1,pk2969,check2969⟩

private noncomputable def pk2970 : Packet EdenMoment.prices 2970 Bundle0371.v2 :=
  witness% EdenMoment.prices 2970 Zone371.valid2 Bundle0371.v2
private theorem check2970 : test 2970 Bundle0371.v2 (EdenMoment.prices 2970) pk2970.result = true := by decide +kernel
theorem ok2970 : Done EdenMoment.prices 2970 := ⟨Bundle0371.v2,pk2970,check2970⟩

private noncomputable def pk2971 : Packet EdenMoment.prices 2971 Bundle0371.v3 :=
  witness% EdenMoment.prices 2971 Zone371.valid3 Bundle0371.v3
private theorem check2971 : test 2971 Bundle0371.v3 (EdenMoment.prices 2971) pk2971.result = true := by decide +kernel
theorem ok2971 : Done EdenMoment.prices 2971 := ⟨Bundle0371.v3,pk2971,check2971⟩
theorem ready : Complete prices 2968 2972 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2968) (EdenMoment.single ok2969)) (EdenMoment.merge (EdenMoment.single ok2970) (EdenMoment.single ok2971)))
end TiltSeg0742
#print axioms TiltSeg0742.ready
