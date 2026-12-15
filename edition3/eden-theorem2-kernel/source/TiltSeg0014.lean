import TiltDB
import TiltImport
import Zone0007
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0014

private noncomputable def pk56 : Packet EdenMoment.prices 56 Bundle0007.v0 :=
  witness% EdenMoment.prices 56 Zone7.valid0 Bundle0007.v0
private theorem check56 : test 56 Bundle0007.v0 (EdenMoment.prices 56) pk56.result = true := by decide +kernel
theorem ok56 : Done EdenMoment.prices 56 := ⟨Bundle0007.v0,pk56,check56⟩

private noncomputable def pk57 : Packet EdenMoment.prices 57 Bundle0007.v1 :=
  witness% EdenMoment.prices 57 Zone7.valid1 Bundle0007.v1
private theorem check57 : test 57 Bundle0007.v1 (EdenMoment.prices 57) pk57.result = true := by decide +kernel
theorem ok57 : Done EdenMoment.prices 57 := ⟨Bundle0007.v1,pk57,check57⟩

private noncomputable def pk58 : Packet EdenMoment.prices 58 Bundle0007.v2 :=
  witness% EdenMoment.prices 58 Zone7.valid2 Bundle0007.v2
private theorem check58 : test 58 Bundle0007.v2 (EdenMoment.prices 58) pk58.result = true := by decide +kernel
theorem ok58 : Done EdenMoment.prices 58 := ⟨Bundle0007.v2,pk58,check58⟩

private noncomputable def pk59 : Packet EdenMoment.prices 59 Bundle0007.v3 :=
  witness% EdenMoment.prices 59 Zone7.valid3 Bundle0007.v3
private theorem check59 : test 59 Bundle0007.v3 (EdenMoment.prices 59) pk59.result = true := by decide +kernel
theorem ok59 : Done EdenMoment.prices 59 := ⟨Bundle0007.v3,pk59,check59⟩
theorem ready : Complete prices 56 60 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok56) (EdenMoment.single ok57)) (EdenMoment.merge (EdenMoment.single ok58) (EdenMoment.single ok59)))
end TiltSeg0014
#print axioms TiltSeg0014.ready
