import TiltDB
import TiltImport
import Zone0339
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0679

private noncomputable def pk2716 : Packet EdenMoment.prices 2716 Bundle0339.v4 :=
  witness% EdenMoment.prices 2716 Zone339.valid4 Bundle0339.v4
private theorem check2716 : test 2716 Bundle0339.v4 (EdenMoment.prices 2716) pk2716.result = true := by decide +kernel
theorem ok2716 : Done EdenMoment.prices 2716 := ⟨Bundle0339.v4,pk2716,check2716⟩

private noncomputable def pk2717 : Packet EdenMoment.prices 2717 Bundle0339.v5 :=
  witness% EdenMoment.prices 2717 Zone339.valid5 Bundle0339.v5
private theorem check2717 : test 2717 Bundle0339.v5 (EdenMoment.prices 2717) pk2717.result = true := by decide +kernel
theorem ok2717 : Done EdenMoment.prices 2717 := ⟨Bundle0339.v5,pk2717,check2717⟩

private noncomputable def pk2718 : Packet EdenMoment.prices 2718 Bundle0339.v6 :=
  witness% EdenMoment.prices 2718 Zone339.valid6 Bundle0339.v6
private theorem check2718 : test 2718 Bundle0339.v6 (EdenMoment.prices 2718) pk2718.result = true := by decide +kernel
theorem ok2718 : Done EdenMoment.prices 2718 := ⟨Bundle0339.v6,pk2718,check2718⟩

private noncomputable def pk2719 : Packet EdenMoment.prices 2719 Bundle0339.v7 :=
  witness% EdenMoment.prices 2719 Zone339.valid7 Bundle0339.v7
private theorem check2719 : test 2719 Bundle0339.v7 (EdenMoment.prices 2719) pk2719.result = true := by decide +kernel
theorem ok2719 : Done EdenMoment.prices 2719 := ⟨Bundle0339.v7,pk2719,check2719⟩
theorem ready : Complete prices 2716 2720 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2716) (EdenMoment.single ok2717)) (EdenMoment.merge (EdenMoment.single ok2718) (EdenMoment.single ok2719)))
end TiltSeg0679
#print axioms TiltSeg0679.ready
