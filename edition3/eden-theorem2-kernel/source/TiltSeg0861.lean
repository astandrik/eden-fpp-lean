import TiltDB
import TiltImport
import Zone0430
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0861

private noncomputable def pk3444 : Packet EdenMoment.prices 3444 Bundle0430.v4 :=
  witness% EdenMoment.prices 3444 Zone430.valid4 Bundle0430.v4
private theorem check3444 : test 3444 Bundle0430.v4 (EdenMoment.prices 3444) pk3444.result = true := by decide +kernel
theorem ok3444 : Done EdenMoment.prices 3444 := ⟨Bundle0430.v4,pk3444,check3444⟩

private noncomputable def pk3445 : Packet EdenMoment.prices 3445 Bundle0430.v5 :=
  witness% EdenMoment.prices 3445 Zone430.valid5 Bundle0430.v5
private theorem check3445 : test 3445 Bundle0430.v5 (EdenMoment.prices 3445) pk3445.result = true := by decide +kernel
theorem ok3445 : Done EdenMoment.prices 3445 := ⟨Bundle0430.v5,pk3445,check3445⟩

private noncomputable def pk3446 : Packet EdenMoment.prices 3446 Bundle0430.v6 :=
  witness% EdenMoment.prices 3446 Zone430.valid6 Bundle0430.v6
private theorem check3446 : test 3446 Bundle0430.v6 (EdenMoment.prices 3446) pk3446.result = true := by decide +kernel
theorem ok3446 : Done EdenMoment.prices 3446 := ⟨Bundle0430.v6,pk3446,check3446⟩

private noncomputable def pk3447 : Packet EdenMoment.prices 3447 Bundle0430.v7 :=
  witness% EdenMoment.prices 3447 Zone430.valid7 Bundle0430.v7
private theorem check3447 : test 3447 Bundle0430.v7 (EdenMoment.prices 3447) pk3447.result = true := by decide +kernel
theorem ok3447 : Done EdenMoment.prices 3447 := ⟨Bundle0430.v7,pk3447,check3447⟩
theorem ready : Complete prices 3444 3448 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3444) (EdenMoment.single ok3445)) (EdenMoment.merge (EdenMoment.single ok3446) (EdenMoment.single ok3447)))
end TiltSeg0861
#print axioms TiltSeg0861.ready
