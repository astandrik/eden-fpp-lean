import TiltDB
import TiltImport
import Zone0175
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0350

private noncomputable def pk1400 : Packet EdenMoment.prices 1400 Bundle0175.v0 :=
  witness% EdenMoment.prices 1400 Zone175.valid0 Bundle0175.v0
private theorem check1400 : test 1400 Bundle0175.v0 (EdenMoment.prices 1400) pk1400.result = true := by decide +kernel
theorem ok1400 : Done EdenMoment.prices 1400 := ⟨Bundle0175.v0,pk1400,check1400⟩

private noncomputable def pk1401 : Packet EdenMoment.prices 1401 Bundle0175.v1 :=
  witness% EdenMoment.prices 1401 Zone175.valid1 Bundle0175.v1
private theorem check1401 : test 1401 Bundle0175.v1 (EdenMoment.prices 1401) pk1401.result = true := by decide +kernel
theorem ok1401 : Done EdenMoment.prices 1401 := ⟨Bundle0175.v1,pk1401,check1401⟩

private noncomputable def pk1402 : Packet EdenMoment.prices 1402 Bundle0175.v2 :=
  witness% EdenMoment.prices 1402 Zone175.valid2 Bundle0175.v2
private theorem check1402 : test 1402 Bundle0175.v2 (EdenMoment.prices 1402) pk1402.result = true := by decide +kernel
theorem ok1402 : Done EdenMoment.prices 1402 := ⟨Bundle0175.v2,pk1402,check1402⟩

private noncomputable def pk1403 : Packet EdenMoment.prices 1403 Bundle0175.v3 :=
  witness% EdenMoment.prices 1403 Zone175.valid3 Bundle0175.v3
private theorem check1403 : test 1403 Bundle0175.v3 (EdenMoment.prices 1403) pk1403.result = true := by decide +kernel
theorem ok1403 : Done EdenMoment.prices 1403 := ⟨Bundle0175.v3,pk1403,check1403⟩
theorem ready : Complete prices 1400 1404 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1400) (EdenMoment.single ok1401)) (EdenMoment.merge (EdenMoment.single ok1402) (EdenMoment.single ok1403)))
end TiltSeg0350
#print axioms TiltSeg0350.ready
