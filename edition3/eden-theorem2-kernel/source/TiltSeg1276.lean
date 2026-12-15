import TiltDB
import TiltImport
import Zone0638
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1276

private noncomputable def pk5104 : Packet EdenMoment.prices 5104 Bundle0638.v0 :=
  witness% EdenMoment.prices 5104 Zone638.valid0 Bundle0638.v0
private theorem check5104 : test 5104 Bundle0638.v0 (EdenMoment.prices 5104) pk5104.result = true := by decide +kernel
theorem ok5104 : Done EdenMoment.prices 5104 := ⟨Bundle0638.v0,pk5104,check5104⟩

private noncomputable def pk5105 : Packet EdenMoment.prices 5105 Bundle0638.v1 :=
  witness% EdenMoment.prices 5105 Zone638.valid1 Bundle0638.v1
private theorem check5105 : test 5105 Bundle0638.v1 (EdenMoment.prices 5105) pk5105.result = true := by decide +kernel
theorem ok5105 : Done EdenMoment.prices 5105 := ⟨Bundle0638.v1,pk5105,check5105⟩

private noncomputable def pk5106 : Packet EdenMoment.prices 5106 Bundle0638.v2 :=
  witness% EdenMoment.prices 5106 Zone638.valid2 Bundle0638.v2
private theorem check5106 : test 5106 Bundle0638.v2 (EdenMoment.prices 5106) pk5106.result = true := by decide +kernel
theorem ok5106 : Done EdenMoment.prices 5106 := ⟨Bundle0638.v2,pk5106,check5106⟩

private noncomputable def pk5107 : Packet EdenMoment.prices 5107 Bundle0638.v3 :=
  witness% EdenMoment.prices 5107 Zone638.valid3 Bundle0638.v3
private theorem check5107 : test 5107 Bundle0638.v3 (EdenMoment.prices 5107) pk5107.result = true := by decide +kernel
theorem ok5107 : Done EdenMoment.prices 5107 := ⟨Bundle0638.v3,pk5107,check5107⟩
theorem ready : Complete prices 5104 5108 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5104) (EdenMoment.single ok5105)) (EdenMoment.merge (EdenMoment.single ok5106) (EdenMoment.single ok5107)))
end TiltSeg1276
#print axioms TiltSeg1276.ready
