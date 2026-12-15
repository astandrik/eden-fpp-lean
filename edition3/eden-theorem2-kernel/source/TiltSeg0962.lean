import TiltDB
import TiltImport
import Zone0481
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0962

private noncomputable def pk3848 : Packet EdenMoment.prices 3848 Bundle0481.v0 :=
  witness% EdenMoment.prices 3848 Zone481.valid0 Bundle0481.v0
private theorem check3848 : test 3848 Bundle0481.v0 (EdenMoment.prices 3848) pk3848.result = true := by decide +kernel
theorem ok3848 : Done EdenMoment.prices 3848 := ⟨Bundle0481.v0,pk3848,check3848⟩

private noncomputable def pk3849 : Packet EdenMoment.prices 3849 Bundle0481.v1 :=
  witness% EdenMoment.prices 3849 Zone481.valid1 Bundle0481.v1
private theorem check3849 : test 3849 Bundle0481.v1 (EdenMoment.prices 3849) pk3849.result = true := by decide +kernel
theorem ok3849 : Done EdenMoment.prices 3849 := ⟨Bundle0481.v1,pk3849,check3849⟩

private noncomputable def pk3850 : Packet EdenMoment.prices 3850 Bundle0481.v2 :=
  witness% EdenMoment.prices 3850 Zone481.valid2 Bundle0481.v2
private theorem check3850 : test 3850 Bundle0481.v2 (EdenMoment.prices 3850) pk3850.result = true := by decide +kernel
theorem ok3850 : Done EdenMoment.prices 3850 := ⟨Bundle0481.v2,pk3850,check3850⟩

private noncomputable def pk3851 : Packet EdenMoment.prices 3851 Bundle0481.v3 :=
  witness% EdenMoment.prices 3851 Zone481.valid3 Bundle0481.v3
private theorem check3851 : test 3851 Bundle0481.v3 (EdenMoment.prices 3851) pk3851.result = true := by decide +kernel
theorem ok3851 : Done EdenMoment.prices 3851 := ⟨Bundle0481.v3,pk3851,check3851⟩
theorem ready : Complete prices 3848 3852 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3848) (EdenMoment.single ok3849)) (EdenMoment.merge (EdenMoment.single ok3850) (EdenMoment.single ok3851)))
end TiltSeg0962
#print axioms TiltSeg0962.ready
