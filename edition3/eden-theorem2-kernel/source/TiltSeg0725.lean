import TiltDB
import TiltImport
import Zone0362
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0725

private noncomputable def pk2900 : Packet EdenMoment.prices 2900 Bundle0362.v4 :=
  witness% EdenMoment.prices 2900 Zone362.valid4 Bundle0362.v4
private theorem check2900 : test 2900 Bundle0362.v4 (EdenMoment.prices 2900) pk2900.result = true := by decide +kernel
theorem ok2900 : Done EdenMoment.prices 2900 := ⟨Bundle0362.v4,pk2900,check2900⟩

private noncomputable def pk2901 : Packet EdenMoment.prices 2901 Bundle0362.v5 :=
  witness% EdenMoment.prices 2901 Zone362.valid5 Bundle0362.v5
private theorem check2901 : test 2901 Bundle0362.v5 (EdenMoment.prices 2901) pk2901.result = true := by decide +kernel
theorem ok2901 : Done EdenMoment.prices 2901 := ⟨Bundle0362.v5,pk2901,check2901⟩

private noncomputable def pk2902 : Packet EdenMoment.prices 2902 Bundle0362.v6 :=
  witness% EdenMoment.prices 2902 Zone362.valid6 Bundle0362.v6
private theorem check2902 : test 2902 Bundle0362.v6 (EdenMoment.prices 2902) pk2902.result = true := by decide +kernel
theorem ok2902 : Done EdenMoment.prices 2902 := ⟨Bundle0362.v6,pk2902,check2902⟩

private noncomputable def pk2903 : Packet EdenMoment.prices 2903 Bundle0362.v7 :=
  witness% EdenMoment.prices 2903 Zone362.valid7 Bundle0362.v7
private theorem check2903 : test 2903 Bundle0362.v7 (EdenMoment.prices 2903) pk2903.result = true := by decide +kernel
theorem ok2903 : Done EdenMoment.prices 2903 := ⟨Bundle0362.v7,pk2903,check2903⟩
theorem ready : Complete prices 2900 2904 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2900) (EdenMoment.single ok2901)) (EdenMoment.merge (EdenMoment.single ok2902) (EdenMoment.single ok2903)))
end TiltSeg0725
#print axioms TiltSeg0725.ready
