import TiltDB
import TiltImport
import Zone0120
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0240

private noncomputable def pk960 : Packet EdenMoment.prices 960 Bundle0120.v0 :=
  witness% EdenMoment.prices 960 Zone120.valid0 Bundle0120.v0
private theorem check960 : test 960 Bundle0120.v0 (EdenMoment.prices 960) pk960.result = true := by decide +kernel
theorem ok960 : Done EdenMoment.prices 960 := ⟨Bundle0120.v0,pk960,check960⟩

private noncomputable def pk961 : Packet EdenMoment.prices 961 Bundle0120.v1 :=
  witness% EdenMoment.prices 961 Zone120.valid1 Bundle0120.v1
private theorem check961 : test 961 Bundle0120.v1 (EdenMoment.prices 961) pk961.result = true := by decide +kernel
theorem ok961 : Done EdenMoment.prices 961 := ⟨Bundle0120.v1,pk961,check961⟩

private noncomputable def pk962 : Packet EdenMoment.prices 962 Bundle0120.v2 :=
  witness% EdenMoment.prices 962 Zone120.valid2 Bundle0120.v2
private theorem check962 : test 962 Bundle0120.v2 (EdenMoment.prices 962) pk962.result = true := by decide +kernel
theorem ok962 : Done EdenMoment.prices 962 := ⟨Bundle0120.v2,pk962,check962⟩

private noncomputable def pk963 : Packet EdenMoment.prices 963 Bundle0120.v3 :=
  witness% EdenMoment.prices 963 Zone120.valid3 Bundle0120.v3
private theorem check963 : test 963 Bundle0120.v3 (EdenMoment.prices 963) pk963.result = true := by decide +kernel
theorem ok963 : Done EdenMoment.prices 963 := ⟨Bundle0120.v3,pk963,check963⟩
theorem ready : Complete prices 960 964 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok960) (EdenMoment.single ok961)) (EdenMoment.merge (EdenMoment.single ok962) (EdenMoment.single ok963)))
end TiltSeg0240
#print axioms TiltSeg0240.ready
