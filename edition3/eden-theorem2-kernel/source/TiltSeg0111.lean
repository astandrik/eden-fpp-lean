import TiltDB
import TiltImport
import Zone0055
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0111

private noncomputable def pk444 : Packet EdenMoment.prices 444 Bundle0055.v4 :=
  witness% EdenMoment.prices 444 Zone55.valid4 Bundle0055.v4
private theorem check444 : test 444 Bundle0055.v4 (EdenMoment.prices 444) pk444.result = true := by decide +kernel
theorem ok444 : Done EdenMoment.prices 444 := ⟨Bundle0055.v4,pk444,check444⟩

private noncomputable def pk445 : Packet EdenMoment.prices 445 Bundle0055.v5 :=
  witness% EdenMoment.prices 445 Zone55.valid5 Bundle0055.v5
private theorem check445 : test 445 Bundle0055.v5 (EdenMoment.prices 445) pk445.result = true := by decide +kernel
theorem ok445 : Done EdenMoment.prices 445 := ⟨Bundle0055.v5,pk445,check445⟩

private noncomputable def pk446 : Packet EdenMoment.prices 446 Bundle0055.v6 :=
  witness% EdenMoment.prices 446 Zone55.valid6 Bundle0055.v6
private theorem check446 : test 446 Bundle0055.v6 (EdenMoment.prices 446) pk446.result = true := by decide +kernel
theorem ok446 : Done EdenMoment.prices 446 := ⟨Bundle0055.v6,pk446,check446⟩

private noncomputable def pk447 : Packet EdenMoment.prices 447 Bundle0055.v7 :=
  witness% EdenMoment.prices 447 Zone55.valid7 Bundle0055.v7
private theorem check447 : test 447 Bundle0055.v7 (EdenMoment.prices 447) pk447.result = true := by decide +kernel
theorem ok447 : Done EdenMoment.prices 447 := ⟨Bundle0055.v7,pk447,check447⟩
theorem ready : Complete prices 444 448 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok444) (EdenMoment.single ok445)) (EdenMoment.merge (EdenMoment.single ok446) (EdenMoment.single ok447)))
end TiltSeg0111
#print axioms TiltSeg0111.ready
