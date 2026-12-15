import TiltDB
import TiltImport
import Zone0788
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1576

private noncomputable def pk6304 : Packet EdenMoment.prices 6304 Bundle0788.v0 :=
  witness% EdenMoment.prices 6304 Zone788.valid0 Bundle0788.v0
private theorem check6304 : test 6304 Bundle0788.v0 (EdenMoment.prices 6304) pk6304.result = true := by decide +kernel
theorem ok6304 : Done EdenMoment.prices 6304 := ⟨Bundle0788.v0,pk6304,check6304⟩

private noncomputable def pk6305 : Packet EdenMoment.prices 6305 Bundle0788.v1 :=
  witness% EdenMoment.prices 6305 Zone788.valid1 Bundle0788.v1
private theorem check6305 : test 6305 Bundle0788.v1 (EdenMoment.prices 6305) pk6305.result = true := by decide +kernel
theorem ok6305 : Done EdenMoment.prices 6305 := ⟨Bundle0788.v1,pk6305,check6305⟩

private noncomputable def pk6306 : Packet EdenMoment.prices 6306 Bundle0788.v2 :=
  witness% EdenMoment.prices 6306 Zone788.valid2 Bundle0788.v2
private theorem check6306 : test 6306 Bundle0788.v2 (EdenMoment.prices 6306) pk6306.result = true := by decide +kernel
theorem ok6306 : Done EdenMoment.prices 6306 := ⟨Bundle0788.v2,pk6306,check6306⟩

private noncomputable def pk6307 : Packet EdenMoment.prices 6307 Bundle0788.v3 :=
  witness% EdenMoment.prices 6307 Zone788.valid3 Bundle0788.v3
private theorem check6307 : test 6307 Bundle0788.v3 (EdenMoment.prices 6307) pk6307.result = true := by decide +kernel
theorem ok6307 : Done EdenMoment.prices 6307 := ⟨Bundle0788.v3,pk6307,check6307⟩
theorem ready : Complete prices 6304 6308 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6304) (EdenMoment.single ok6305)) (EdenMoment.merge (EdenMoment.single ok6306) (EdenMoment.single ok6307)))
end TiltSeg1576
#print axioms TiltSeg1576.ready
