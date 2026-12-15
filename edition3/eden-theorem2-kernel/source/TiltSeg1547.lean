import TiltDB
import TiltImport
import Zone0773
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1547

private noncomputable def pk6188 : Packet EdenMoment.prices 6188 Bundle0773.v4 :=
  witness% EdenMoment.prices 6188 Zone773.valid4 Bundle0773.v4
private theorem check6188 : test 6188 Bundle0773.v4 (EdenMoment.prices 6188) pk6188.result = true := by decide +kernel
theorem ok6188 : Done EdenMoment.prices 6188 := ⟨Bundle0773.v4,pk6188,check6188⟩

private noncomputable def pk6189 : Packet EdenMoment.prices 6189 Bundle0773.v5 :=
  witness% EdenMoment.prices 6189 Zone773.valid5 Bundle0773.v5
private theorem check6189 : test 6189 Bundle0773.v5 (EdenMoment.prices 6189) pk6189.result = true := by decide +kernel
theorem ok6189 : Done EdenMoment.prices 6189 := ⟨Bundle0773.v5,pk6189,check6189⟩

private noncomputable def pk6190 : Packet EdenMoment.prices 6190 Bundle0773.v6 :=
  witness% EdenMoment.prices 6190 Zone773.valid6 Bundle0773.v6
private theorem check6190 : test 6190 Bundle0773.v6 (EdenMoment.prices 6190) pk6190.result = true := by decide +kernel
theorem ok6190 : Done EdenMoment.prices 6190 := ⟨Bundle0773.v6,pk6190,check6190⟩

private noncomputable def pk6191 : Packet EdenMoment.prices 6191 Bundle0773.v7 :=
  witness% EdenMoment.prices 6191 Zone773.valid7 Bundle0773.v7
private theorem check6191 : test 6191 Bundle0773.v7 (EdenMoment.prices 6191) pk6191.result = true := by decide +kernel
theorem ok6191 : Done EdenMoment.prices 6191 := ⟨Bundle0773.v7,pk6191,check6191⟩
theorem ready : Complete prices 6188 6192 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6188) (EdenMoment.single ok6189)) (EdenMoment.merge (EdenMoment.single ok6190) (EdenMoment.single ok6191)))
end TiltSeg1547
#print axioms TiltSeg1547.ready
