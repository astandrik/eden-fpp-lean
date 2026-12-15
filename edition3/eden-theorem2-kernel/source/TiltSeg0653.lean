import TiltDB
import TiltImport
import Zone0326
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0653

private noncomputable def pk2612 : Packet EdenMoment.prices 2612 Bundle0326.v4 :=
  witness% EdenMoment.prices 2612 Zone326.valid4 Bundle0326.v4
private theorem check2612 : test 2612 Bundle0326.v4 (EdenMoment.prices 2612) pk2612.result = true := by decide +kernel
theorem ok2612 : Done EdenMoment.prices 2612 := ⟨Bundle0326.v4,pk2612,check2612⟩

private noncomputable def pk2613 : Packet EdenMoment.prices 2613 Bundle0326.v5 :=
  witness% EdenMoment.prices 2613 Zone326.valid5 Bundle0326.v5
private theorem check2613 : test 2613 Bundle0326.v5 (EdenMoment.prices 2613) pk2613.result = true := by decide +kernel
theorem ok2613 : Done EdenMoment.prices 2613 := ⟨Bundle0326.v5,pk2613,check2613⟩

private noncomputable def pk2614 : Packet EdenMoment.prices 2614 Bundle0326.v6 :=
  witness% EdenMoment.prices 2614 Zone326.valid6 Bundle0326.v6
private theorem check2614 : test 2614 Bundle0326.v6 (EdenMoment.prices 2614) pk2614.result = true := by decide +kernel
theorem ok2614 : Done EdenMoment.prices 2614 := ⟨Bundle0326.v6,pk2614,check2614⟩

private noncomputable def pk2615 : Packet EdenMoment.prices 2615 Bundle0326.v7 :=
  witness% EdenMoment.prices 2615 Zone326.valid7 Bundle0326.v7
private theorem check2615 : test 2615 Bundle0326.v7 (EdenMoment.prices 2615) pk2615.result = true := by decide +kernel
theorem ok2615 : Done EdenMoment.prices 2615 := ⟨Bundle0326.v7,pk2615,check2615⟩
theorem ready : Complete prices 2612 2616 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2612) (EdenMoment.single ok2613)) (EdenMoment.merge (EdenMoment.single ok2614) (EdenMoment.single ok2615)))
end TiltSeg0653
#print axioms TiltSeg0653.ready
