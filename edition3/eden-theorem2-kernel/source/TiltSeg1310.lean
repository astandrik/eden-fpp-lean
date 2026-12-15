import TiltDB
import TiltImport
import Zone0655
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1310

private noncomputable def pk5240 : Packet EdenMoment.prices 5240 Bundle0655.v0 :=
  witness% EdenMoment.prices 5240 Zone655.valid0 Bundle0655.v0
private theorem check5240 : test 5240 Bundle0655.v0 (EdenMoment.prices 5240) pk5240.result = true := by decide +kernel
theorem ok5240 : Done EdenMoment.prices 5240 := ⟨Bundle0655.v0,pk5240,check5240⟩

private noncomputable def pk5241 : Packet EdenMoment.prices 5241 Bundle0655.v1 :=
  witness% EdenMoment.prices 5241 Zone655.valid1 Bundle0655.v1
private theorem check5241 : test 5241 Bundle0655.v1 (EdenMoment.prices 5241) pk5241.result = true := by decide +kernel
theorem ok5241 : Done EdenMoment.prices 5241 := ⟨Bundle0655.v1,pk5241,check5241⟩

private noncomputable def pk5242 : Packet EdenMoment.prices 5242 Bundle0655.v2 :=
  witness% EdenMoment.prices 5242 Zone655.valid2 Bundle0655.v2
private theorem check5242 : test 5242 Bundle0655.v2 (EdenMoment.prices 5242) pk5242.result = true := by decide +kernel
theorem ok5242 : Done EdenMoment.prices 5242 := ⟨Bundle0655.v2,pk5242,check5242⟩

private noncomputable def pk5243 : Packet EdenMoment.prices 5243 Bundle0655.v3 :=
  witness% EdenMoment.prices 5243 Zone655.valid3 Bundle0655.v3
private theorem check5243 : test 5243 Bundle0655.v3 (EdenMoment.prices 5243) pk5243.result = true := by decide +kernel
theorem ok5243 : Done EdenMoment.prices 5243 := ⟨Bundle0655.v3,pk5243,check5243⟩
theorem ready : Complete prices 5240 5244 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5240) (EdenMoment.single ok5241)) (EdenMoment.merge (EdenMoment.single ok5242) (EdenMoment.single ok5243)))
end TiltSeg1310
#print axioms TiltSeg1310.ready
