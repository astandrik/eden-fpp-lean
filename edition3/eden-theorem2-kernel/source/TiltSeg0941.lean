import TiltDB
import TiltImport
import Zone0470
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0941

private noncomputable def pk3764 : Packet EdenMoment.prices 3764 Bundle0470.v4 :=
  witness% EdenMoment.prices 3764 Zone470.valid4 Bundle0470.v4
private theorem check3764 : test 3764 Bundle0470.v4 (EdenMoment.prices 3764) pk3764.result = true := by decide +kernel
theorem ok3764 : Done EdenMoment.prices 3764 := ⟨Bundle0470.v4,pk3764,check3764⟩

private noncomputable def pk3765 : Packet EdenMoment.prices 3765 Bundle0470.v5 :=
  witness% EdenMoment.prices 3765 Zone470.valid5 Bundle0470.v5
private theorem check3765 : test 3765 Bundle0470.v5 (EdenMoment.prices 3765) pk3765.result = true := by decide +kernel
theorem ok3765 : Done EdenMoment.prices 3765 := ⟨Bundle0470.v5,pk3765,check3765⟩

private noncomputable def pk3766 : Packet EdenMoment.prices 3766 Bundle0470.v6 :=
  witness% EdenMoment.prices 3766 Zone470.valid6 Bundle0470.v6
private theorem check3766 : test 3766 Bundle0470.v6 (EdenMoment.prices 3766) pk3766.result = true := by decide +kernel
theorem ok3766 : Done EdenMoment.prices 3766 := ⟨Bundle0470.v6,pk3766,check3766⟩

private noncomputable def pk3767 : Packet EdenMoment.prices 3767 Bundle0470.v7 :=
  witness% EdenMoment.prices 3767 Zone470.valid7 Bundle0470.v7
private theorem check3767 : test 3767 Bundle0470.v7 (EdenMoment.prices 3767) pk3767.result = true := by decide +kernel
theorem ok3767 : Done EdenMoment.prices 3767 := ⟨Bundle0470.v7,pk3767,check3767⟩
theorem ready : Complete prices 3764 3768 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3764) (EdenMoment.single ok3765)) (EdenMoment.merge (EdenMoment.single ok3766) (EdenMoment.single ok3767)))
end TiltSeg0941
#print axioms TiltSeg0941.ready
