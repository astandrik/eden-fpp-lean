import TiltDB
import TiltImport
import Zone0102
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0204

private noncomputable def pk816 : Packet EdenMoment.prices 816 Bundle0102.v0 :=
  witness% EdenMoment.prices 816 Zone102.valid0 Bundle0102.v0
private theorem check816 : test 816 Bundle0102.v0 (EdenMoment.prices 816) pk816.result = true := by decide +kernel
theorem ok816 : Done EdenMoment.prices 816 := ⟨Bundle0102.v0,pk816,check816⟩

private noncomputable def pk817 : Packet EdenMoment.prices 817 Bundle0102.v1 :=
  witness% EdenMoment.prices 817 Zone102.valid1 Bundle0102.v1
private theorem check817 : test 817 Bundle0102.v1 (EdenMoment.prices 817) pk817.result = true := by decide +kernel
theorem ok817 : Done EdenMoment.prices 817 := ⟨Bundle0102.v1,pk817,check817⟩

private noncomputable def pk818 : Packet EdenMoment.prices 818 Bundle0102.v2 :=
  witness% EdenMoment.prices 818 Zone102.valid2 Bundle0102.v2
private theorem check818 : test 818 Bundle0102.v2 (EdenMoment.prices 818) pk818.result = true := by decide +kernel
theorem ok818 : Done EdenMoment.prices 818 := ⟨Bundle0102.v2,pk818,check818⟩

private noncomputable def pk819 : Packet EdenMoment.prices 819 Bundle0102.v3 :=
  witness% EdenMoment.prices 819 Zone102.valid3 Bundle0102.v3
private theorem check819 : test 819 Bundle0102.v3 (EdenMoment.prices 819) pk819.result = true := by decide +kernel
theorem ok819 : Done EdenMoment.prices 819 := ⟨Bundle0102.v3,pk819,check819⟩
theorem ready : Complete prices 816 820 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok816) (EdenMoment.single ok817)) (EdenMoment.merge (EdenMoment.single ok818) (EdenMoment.single ok819)))
end TiltSeg0204
#print axioms TiltSeg0204.ready
