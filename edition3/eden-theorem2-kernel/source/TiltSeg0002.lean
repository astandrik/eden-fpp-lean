import TiltDB
import TiltImport
import Zone0001
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0002

private noncomputable def pk8 : Packet EdenMoment.prices 8 Bundle0001.v0 :=
  witness% EdenMoment.prices 8 Zone1.valid0 Bundle0001.v0
private theorem check8 : test 8 Bundle0001.v0 (EdenMoment.prices 8) pk8.result = true := by decide +kernel
theorem ok8 : Done EdenMoment.prices 8 := ⟨Bundle0001.v0,pk8,check8⟩

private noncomputable def pk9 : Packet EdenMoment.prices 9 Bundle0001.v1 :=
  witness% EdenMoment.prices 9 Zone1.valid1 Bundle0001.v1
private theorem check9 : test 9 Bundle0001.v1 (EdenMoment.prices 9) pk9.result = true := by decide +kernel
theorem ok9 : Done EdenMoment.prices 9 := ⟨Bundle0001.v1,pk9,check9⟩

private noncomputable def pk10 : Packet EdenMoment.prices 10 Bundle0001.v2 :=
  witness% EdenMoment.prices 10 Zone1.valid2 Bundle0001.v2
private theorem check10 : test 10 Bundle0001.v2 (EdenMoment.prices 10) pk10.result = true := by decide +kernel
theorem ok10 : Done EdenMoment.prices 10 := ⟨Bundle0001.v2,pk10,check10⟩

private noncomputable def pk11 : Packet EdenMoment.prices 11 Bundle0001.v3 :=
  witness% EdenMoment.prices 11 Zone1.valid3 Bundle0001.v3
private theorem check11 : test 11 Bundle0001.v3 (EdenMoment.prices 11) pk11.result = true := by decide +kernel
theorem ok11 : Done EdenMoment.prices 11 := ⟨Bundle0001.v3,pk11,check11⟩
theorem ready : Complete prices 8 12 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok8) (EdenMoment.single ok9)) (EdenMoment.merge (EdenMoment.single ok10) (EdenMoment.single ok11)))
end TiltSeg0002
#print axioms TiltSeg0002.ready
