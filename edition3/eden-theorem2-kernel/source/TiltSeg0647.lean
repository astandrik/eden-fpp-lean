import TiltDB
import TiltImport
import Zone0323
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0647

private noncomputable def pk2588 : Packet EdenMoment.prices 2588 Bundle0323.v4 :=
  witness% EdenMoment.prices 2588 Zone323.valid4 Bundle0323.v4
private theorem check2588 : test 2588 Bundle0323.v4 (EdenMoment.prices 2588) pk2588.result = true := by decide +kernel
theorem ok2588 : Done EdenMoment.prices 2588 := ⟨Bundle0323.v4,pk2588,check2588⟩

private noncomputable def pk2589 : Packet EdenMoment.prices 2589 Bundle0323.v5 :=
  witness% EdenMoment.prices 2589 Zone323.valid5 Bundle0323.v5
private theorem check2589 : test 2589 Bundle0323.v5 (EdenMoment.prices 2589) pk2589.result = true := by decide +kernel
theorem ok2589 : Done EdenMoment.prices 2589 := ⟨Bundle0323.v5,pk2589,check2589⟩

private noncomputable def pk2590 : Packet EdenMoment.prices 2590 Bundle0323.v6 :=
  witness% EdenMoment.prices 2590 Zone323.valid6 Bundle0323.v6
private theorem check2590 : test 2590 Bundle0323.v6 (EdenMoment.prices 2590) pk2590.result = true := by decide +kernel
theorem ok2590 : Done EdenMoment.prices 2590 := ⟨Bundle0323.v6,pk2590,check2590⟩

private noncomputable def pk2591 : Packet EdenMoment.prices 2591 Bundle0323.v7 :=
  witness% EdenMoment.prices 2591 Zone323.valid7 Bundle0323.v7
private theorem check2591 : test 2591 Bundle0323.v7 (EdenMoment.prices 2591) pk2591.result = true := by decide +kernel
theorem ok2591 : Done EdenMoment.prices 2591 := ⟨Bundle0323.v7,pk2591,check2591⟩
theorem ready : Complete prices 2588 2592 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2588) (EdenMoment.single ok2589)) (EdenMoment.merge (EdenMoment.single ok2590) (EdenMoment.single ok2591)))
end TiltSeg0647
#print axioms TiltSeg0647.ready
