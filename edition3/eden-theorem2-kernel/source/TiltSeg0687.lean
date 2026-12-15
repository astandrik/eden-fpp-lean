import TiltDB
import TiltImport
import Zone0343
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0687

private noncomputable def pk2748 : Packet EdenMoment.prices 2748 Bundle0343.v4 :=
  witness% EdenMoment.prices 2748 Zone343.valid4 Bundle0343.v4
private theorem check2748 : test 2748 Bundle0343.v4 (EdenMoment.prices 2748) pk2748.result = true := by decide +kernel
theorem ok2748 : Done EdenMoment.prices 2748 := ⟨Bundle0343.v4,pk2748,check2748⟩

private noncomputable def pk2749 : Packet EdenMoment.prices 2749 Bundle0343.v5 :=
  witness% EdenMoment.prices 2749 Zone343.valid5 Bundle0343.v5
private theorem check2749 : test 2749 Bundle0343.v5 (EdenMoment.prices 2749) pk2749.result = true := by decide +kernel
theorem ok2749 : Done EdenMoment.prices 2749 := ⟨Bundle0343.v5,pk2749,check2749⟩

private noncomputable def pk2750 : Packet EdenMoment.prices 2750 Bundle0343.v6 :=
  witness% EdenMoment.prices 2750 Zone343.valid6 Bundle0343.v6
private theorem check2750 : test 2750 Bundle0343.v6 (EdenMoment.prices 2750) pk2750.result = true := by decide +kernel
theorem ok2750 : Done EdenMoment.prices 2750 := ⟨Bundle0343.v6,pk2750,check2750⟩

private noncomputable def pk2751 : Packet EdenMoment.prices 2751 Bundle0343.v7 :=
  witness% EdenMoment.prices 2751 Zone343.valid7 Bundle0343.v7
private theorem check2751 : test 2751 Bundle0343.v7 (EdenMoment.prices 2751) pk2751.result = true := by decide +kernel
theorem ok2751 : Done EdenMoment.prices 2751 := ⟨Bundle0343.v7,pk2751,check2751⟩
theorem ready : Complete prices 2748 2752 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2748) (EdenMoment.single ok2749)) (EdenMoment.merge (EdenMoment.single ok2750) (EdenMoment.single ok2751)))
end TiltSeg0687
#print axioms TiltSeg0687.ready
