import TiltDB
import TiltImport
import Zone0453
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0907

private noncomputable def pk3628 : Packet EdenMoment.prices 3628 Bundle0453.v4 :=
  witness% EdenMoment.prices 3628 Zone453.valid4 Bundle0453.v4
private theorem check3628 : test 3628 Bundle0453.v4 (EdenMoment.prices 3628) pk3628.result = true := by decide +kernel
theorem ok3628 : Done EdenMoment.prices 3628 := ⟨Bundle0453.v4,pk3628,check3628⟩

private noncomputable def pk3629 : Packet EdenMoment.prices 3629 Bundle0453.v5 :=
  witness% EdenMoment.prices 3629 Zone453.valid5 Bundle0453.v5
private theorem check3629 : test 3629 Bundle0453.v5 (EdenMoment.prices 3629) pk3629.result = true := by decide +kernel
theorem ok3629 : Done EdenMoment.prices 3629 := ⟨Bundle0453.v5,pk3629,check3629⟩

private noncomputable def pk3630 : Packet EdenMoment.prices 3630 Bundle0453.v6 :=
  witness% EdenMoment.prices 3630 Zone453.valid6 Bundle0453.v6
private theorem check3630 : test 3630 Bundle0453.v6 (EdenMoment.prices 3630) pk3630.result = true := by decide +kernel
theorem ok3630 : Done EdenMoment.prices 3630 := ⟨Bundle0453.v6,pk3630,check3630⟩

private noncomputable def pk3631 : Packet EdenMoment.prices 3631 Bundle0453.v7 :=
  witness% EdenMoment.prices 3631 Zone453.valid7 Bundle0453.v7
private theorem check3631 : test 3631 Bundle0453.v7 (EdenMoment.prices 3631) pk3631.result = true := by decide +kernel
theorem ok3631 : Done EdenMoment.prices 3631 := ⟨Bundle0453.v7,pk3631,check3631⟩
theorem ready : Complete prices 3628 3632 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3628) (EdenMoment.single ok3629)) (EdenMoment.merge (EdenMoment.single ok3630) (EdenMoment.single ok3631)))
end TiltSeg0907
#print axioms TiltSeg0907.ready
