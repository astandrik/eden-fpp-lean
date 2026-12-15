import TiltDB
import TiltImport
import Zone0352
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0704

private noncomputable def pk2816 : Packet EdenMoment.prices 2816 Bundle0352.v0 :=
  witness% EdenMoment.prices 2816 Zone352.valid0 Bundle0352.v0
private theorem check2816 : test 2816 Bundle0352.v0 (EdenMoment.prices 2816) pk2816.result = true := by decide +kernel
theorem ok2816 : Done EdenMoment.prices 2816 := ⟨Bundle0352.v0,pk2816,check2816⟩

private noncomputable def pk2817 : Packet EdenMoment.prices 2817 Bundle0352.v1 :=
  witness% EdenMoment.prices 2817 Zone352.valid1 Bundle0352.v1
private theorem check2817 : test 2817 Bundle0352.v1 (EdenMoment.prices 2817) pk2817.result = true := by decide +kernel
theorem ok2817 : Done EdenMoment.prices 2817 := ⟨Bundle0352.v1,pk2817,check2817⟩

private noncomputable def pk2818 : Packet EdenMoment.prices 2818 Bundle0352.v2 :=
  witness% EdenMoment.prices 2818 Zone352.valid2 Bundle0352.v2
private theorem check2818 : test 2818 Bundle0352.v2 (EdenMoment.prices 2818) pk2818.result = true := by decide +kernel
theorem ok2818 : Done EdenMoment.prices 2818 := ⟨Bundle0352.v2,pk2818,check2818⟩

private noncomputable def pk2819 : Packet EdenMoment.prices 2819 Bundle0352.v3 :=
  witness% EdenMoment.prices 2819 Zone352.valid3 Bundle0352.v3
private theorem check2819 : test 2819 Bundle0352.v3 (EdenMoment.prices 2819) pk2819.result = true := by decide +kernel
theorem ok2819 : Done EdenMoment.prices 2819 := ⟨Bundle0352.v3,pk2819,check2819⟩
theorem ready : Complete prices 2816 2820 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2816) (EdenMoment.single ok2817)) (EdenMoment.merge (EdenMoment.single ok2818) (EdenMoment.single ok2819)))
end TiltSeg0704
#print axioms TiltSeg0704.ready
