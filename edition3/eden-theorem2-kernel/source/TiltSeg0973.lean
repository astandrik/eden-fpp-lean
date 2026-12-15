import TiltDB
import TiltImport
import Zone0486
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0973

private noncomputable def pk3892 : Packet EdenMoment.prices 3892 Bundle0486.v4 :=
  witness% EdenMoment.prices 3892 Zone486.valid4 Bundle0486.v4
private theorem check3892 : test 3892 Bundle0486.v4 (EdenMoment.prices 3892) pk3892.result = true := by decide +kernel
theorem ok3892 : Done EdenMoment.prices 3892 := ⟨Bundle0486.v4,pk3892,check3892⟩

private noncomputable def pk3893 : Packet EdenMoment.prices 3893 Bundle0486.v5 :=
  witness% EdenMoment.prices 3893 Zone486.valid5 Bundle0486.v5
private theorem check3893 : test 3893 Bundle0486.v5 (EdenMoment.prices 3893) pk3893.result = true := by decide +kernel
theorem ok3893 : Done EdenMoment.prices 3893 := ⟨Bundle0486.v5,pk3893,check3893⟩

private noncomputable def pk3894 : Packet EdenMoment.prices 3894 Bundle0486.v6 :=
  witness% EdenMoment.prices 3894 Zone486.valid6 Bundle0486.v6
private theorem check3894 : test 3894 Bundle0486.v6 (EdenMoment.prices 3894) pk3894.result = true := by decide +kernel
theorem ok3894 : Done EdenMoment.prices 3894 := ⟨Bundle0486.v6,pk3894,check3894⟩

private noncomputable def pk3895 : Packet EdenMoment.prices 3895 Bundle0486.v7 :=
  witness% EdenMoment.prices 3895 Zone486.valid7 Bundle0486.v7
private theorem check3895 : test 3895 Bundle0486.v7 (EdenMoment.prices 3895) pk3895.result = true := by decide +kernel
theorem ok3895 : Done EdenMoment.prices 3895 := ⟨Bundle0486.v7,pk3895,check3895⟩
theorem ready : Complete prices 3892 3896 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3892) (EdenMoment.single ok3893)) (EdenMoment.merge (EdenMoment.single ok3894) (EdenMoment.single ok3895)))
end TiltSeg0973
#print axioms TiltSeg0973.ready
