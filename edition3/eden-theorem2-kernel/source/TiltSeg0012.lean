import TiltDB
import TiltImport
import Zone0006
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0012

private noncomputable def pk48 : Packet EdenMoment.prices 48 Bundle0006.v0 :=
  witness% EdenMoment.prices 48 Zone6.valid0 Bundle0006.v0
private theorem check48 : test 48 Bundle0006.v0 (EdenMoment.prices 48) pk48.result = true := by decide +kernel
theorem ok48 : Done EdenMoment.prices 48 := ⟨Bundle0006.v0,pk48,check48⟩

private noncomputable def pk49 : Packet EdenMoment.prices 49 Bundle0006.v1 :=
  witness% EdenMoment.prices 49 Zone6.valid1 Bundle0006.v1
private theorem check49 : test 49 Bundle0006.v1 (EdenMoment.prices 49) pk49.result = true := by decide +kernel
theorem ok49 : Done EdenMoment.prices 49 := ⟨Bundle0006.v1,pk49,check49⟩

private noncomputable def pk50 : Packet EdenMoment.prices 50 Bundle0006.v2 :=
  witness% EdenMoment.prices 50 Zone6.valid2 Bundle0006.v2
private theorem check50 : test 50 Bundle0006.v2 (EdenMoment.prices 50) pk50.result = true := by decide +kernel
theorem ok50 : Done EdenMoment.prices 50 := ⟨Bundle0006.v2,pk50,check50⟩

private noncomputable def pk51 : Packet EdenMoment.prices 51 Bundle0006.v3 :=
  witness% EdenMoment.prices 51 Zone6.valid3 Bundle0006.v3
private theorem check51 : test 51 Bundle0006.v3 (EdenMoment.prices 51) pk51.result = true := by decide +kernel
theorem ok51 : Done EdenMoment.prices 51 := ⟨Bundle0006.v3,pk51,check51⟩
theorem ready : Complete prices 48 52 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok48) (EdenMoment.single ok49)) (EdenMoment.merge (EdenMoment.single ok50) (EdenMoment.single ok51)))
end TiltSeg0012
#print axioms TiltSeg0012.ready
