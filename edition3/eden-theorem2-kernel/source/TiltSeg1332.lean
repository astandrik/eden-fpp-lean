import TiltDB
import TiltImport
import Zone0666
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1332

private noncomputable def pk5328 : Packet EdenMoment.prices 5328 Bundle0666.v0 :=
  witness% EdenMoment.prices 5328 Zone666.valid0 Bundle0666.v0
private theorem check5328 : test 5328 Bundle0666.v0 (EdenMoment.prices 5328) pk5328.result = true := by decide +kernel
theorem ok5328 : Done EdenMoment.prices 5328 := ⟨Bundle0666.v0,pk5328,check5328⟩

private noncomputable def pk5329 : Packet EdenMoment.prices 5329 Bundle0666.v1 :=
  witness% EdenMoment.prices 5329 Zone666.valid1 Bundle0666.v1
private theorem check5329 : test 5329 Bundle0666.v1 (EdenMoment.prices 5329) pk5329.result = true := by decide +kernel
theorem ok5329 : Done EdenMoment.prices 5329 := ⟨Bundle0666.v1,pk5329,check5329⟩

private noncomputable def pk5330 : Packet EdenMoment.prices 5330 Bundle0666.v2 :=
  witness% EdenMoment.prices 5330 Zone666.valid2 Bundle0666.v2
private theorem check5330 : test 5330 Bundle0666.v2 (EdenMoment.prices 5330) pk5330.result = true := by decide +kernel
theorem ok5330 : Done EdenMoment.prices 5330 := ⟨Bundle0666.v2,pk5330,check5330⟩

private noncomputable def pk5331 : Packet EdenMoment.prices 5331 Bundle0666.v3 :=
  witness% EdenMoment.prices 5331 Zone666.valid3 Bundle0666.v3
private theorem check5331 : test 5331 Bundle0666.v3 (EdenMoment.prices 5331) pk5331.result = true := by decide +kernel
theorem ok5331 : Done EdenMoment.prices 5331 := ⟨Bundle0666.v3,pk5331,check5331⟩
theorem ready : Complete prices 5328 5332 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5328) (EdenMoment.single ok5329)) (EdenMoment.merge (EdenMoment.single ok5330) (EdenMoment.single ok5331)))
end TiltSeg1332
#print axioms TiltSeg1332.ready
