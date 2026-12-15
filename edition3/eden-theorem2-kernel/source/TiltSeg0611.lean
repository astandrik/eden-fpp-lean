import TiltDB
import TiltImport
import Zone0305
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0611

private noncomputable def pk2444 : Packet EdenMoment.prices 2444 Bundle0305.v4 :=
  witness% EdenMoment.prices 2444 Zone305.valid4 Bundle0305.v4
private theorem check2444 : test 2444 Bundle0305.v4 (EdenMoment.prices 2444) pk2444.result = true := by decide +kernel
theorem ok2444 : Done EdenMoment.prices 2444 := ⟨Bundle0305.v4,pk2444,check2444⟩

private noncomputable def pk2445 : Packet EdenMoment.prices 2445 Bundle0305.v5 :=
  witness% EdenMoment.prices 2445 Zone305.valid5 Bundle0305.v5
private theorem check2445 : test 2445 Bundle0305.v5 (EdenMoment.prices 2445) pk2445.result = true := by decide +kernel
theorem ok2445 : Done EdenMoment.prices 2445 := ⟨Bundle0305.v5,pk2445,check2445⟩

private noncomputable def pk2446 : Packet EdenMoment.prices 2446 Bundle0305.v6 :=
  witness% EdenMoment.prices 2446 Zone305.valid6 Bundle0305.v6
private theorem check2446 : test 2446 Bundle0305.v6 (EdenMoment.prices 2446) pk2446.result = true := by decide +kernel
theorem ok2446 : Done EdenMoment.prices 2446 := ⟨Bundle0305.v6,pk2446,check2446⟩

private noncomputable def pk2447 : Packet EdenMoment.prices 2447 Bundle0305.v7 :=
  witness% EdenMoment.prices 2447 Zone305.valid7 Bundle0305.v7
private theorem check2447 : test 2447 Bundle0305.v7 (EdenMoment.prices 2447) pk2447.result = true := by decide +kernel
theorem ok2447 : Done EdenMoment.prices 2447 := ⟨Bundle0305.v7,pk2447,check2447⟩
theorem ready : Complete prices 2444 2448 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2444) (EdenMoment.single ok2445)) (EdenMoment.merge (EdenMoment.single ok2446) (EdenMoment.single ok2447)))
end TiltSeg0611
#print axioms TiltSeg0611.ready
