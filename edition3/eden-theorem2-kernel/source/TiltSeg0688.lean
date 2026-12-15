import TiltDB
import TiltImport
import Zone0344
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0688

private noncomputable def pk2752 : Packet EdenMoment.prices 2752 Bundle0344.v0 :=
  witness% EdenMoment.prices 2752 Zone344.valid0 Bundle0344.v0
private theorem check2752 : test 2752 Bundle0344.v0 (EdenMoment.prices 2752) pk2752.result = true := by decide +kernel
theorem ok2752 : Done EdenMoment.prices 2752 := ⟨Bundle0344.v0,pk2752,check2752⟩

private noncomputable def pk2753 : Packet EdenMoment.prices 2753 Bundle0344.v1 :=
  witness% EdenMoment.prices 2753 Zone344.valid1 Bundle0344.v1
private theorem check2753 : test 2753 Bundle0344.v1 (EdenMoment.prices 2753) pk2753.result = true := by decide +kernel
theorem ok2753 : Done EdenMoment.prices 2753 := ⟨Bundle0344.v1,pk2753,check2753⟩

private noncomputable def pk2754 : Packet EdenMoment.prices 2754 Bundle0344.v2 :=
  witness% EdenMoment.prices 2754 Zone344.valid2 Bundle0344.v2
private theorem check2754 : test 2754 Bundle0344.v2 (EdenMoment.prices 2754) pk2754.result = true := by decide +kernel
theorem ok2754 : Done EdenMoment.prices 2754 := ⟨Bundle0344.v2,pk2754,check2754⟩

private noncomputable def pk2755 : Packet EdenMoment.prices 2755 Bundle0344.v3 :=
  witness% EdenMoment.prices 2755 Zone344.valid3 Bundle0344.v3
private theorem check2755 : test 2755 Bundle0344.v3 (EdenMoment.prices 2755) pk2755.result = true := by decide +kernel
theorem ok2755 : Done EdenMoment.prices 2755 := ⟨Bundle0344.v3,pk2755,check2755⟩
theorem ready : Complete prices 2752 2756 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2752) (EdenMoment.single ok2753)) (EdenMoment.merge (EdenMoment.single ok2754) (EdenMoment.single ok2755)))
end TiltSeg0688
#print axioms TiltSeg0688.ready
