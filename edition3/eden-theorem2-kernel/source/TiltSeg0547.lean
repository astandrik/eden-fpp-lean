import TiltDB
import TiltImport
import Zone0273
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0547

private noncomputable def pk2188 : Packet EdenMoment.prices 2188 Bundle0273.v4 :=
  witness% EdenMoment.prices 2188 Zone273.valid4 Bundle0273.v4
private theorem check2188 : test 2188 Bundle0273.v4 (EdenMoment.prices 2188) pk2188.result = true := by decide +kernel
theorem ok2188 : Done EdenMoment.prices 2188 := ⟨Bundle0273.v4,pk2188,check2188⟩

private noncomputable def pk2189 : Packet EdenMoment.prices 2189 Bundle0273.v5 :=
  witness% EdenMoment.prices 2189 Zone273.valid5 Bundle0273.v5
private theorem check2189 : test 2189 Bundle0273.v5 (EdenMoment.prices 2189) pk2189.result = true := by decide +kernel
theorem ok2189 : Done EdenMoment.prices 2189 := ⟨Bundle0273.v5,pk2189,check2189⟩

private noncomputable def pk2190 : Packet EdenMoment.prices 2190 Bundle0273.v6 :=
  witness% EdenMoment.prices 2190 Zone273.valid6 Bundle0273.v6
private theorem check2190 : test 2190 Bundle0273.v6 (EdenMoment.prices 2190) pk2190.result = true := by decide +kernel
theorem ok2190 : Done EdenMoment.prices 2190 := ⟨Bundle0273.v6,pk2190,check2190⟩

private noncomputable def pk2191 : Packet EdenMoment.prices 2191 Bundle0273.v7 :=
  witness% EdenMoment.prices 2191 Zone273.valid7 Bundle0273.v7
private theorem check2191 : test 2191 Bundle0273.v7 (EdenMoment.prices 2191) pk2191.result = true := by decide +kernel
theorem ok2191 : Done EdenMoment.prices 2191 := ⟨Bundle0273.v7,pk2191,check2191⟩
theorem ready : Complete prices 2188 2192 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2188) (EdenMoment.single ok2189)) (EdenMoment.merge (EdenMoment.single ok2190) (EdenMoment.single ok2191)))
end TiltSeg0547
#print axioms TiltSeg0547.ready
