import TiltDB
import TiltImport
import Zone0757
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1515

private noncomputable def pk6060 : Packet EdenMoment.prices 6060 Bundle0757.v4 :=
  witness% EdenMoment.prices 6060 Zone757.valid4 Bundle0757.v4
private theorem check6060 : test 6060 Bundle0757.v4 (EdenMoment.prices 6060) pk6060.result = true := by decide +kernel
theorem ok6060 : Done EdenMoment.prices 6060 := ⟨Bundle0757.v4,pk6060,check6060⟩

private noncomputable def pk6061 : Packet EdenMoment.prices 6061 Bundle0757.v5 :=
  witness% EdenMoment.prices 6061 Zone757.valid5 Bundle0757.v5
private theorem check6061 : test 6061 Bundle0757.v5 (EdenMoment.prices 6061) pk6061.result = true := by decide +kernel
theorem ok6061 : Done EdenMoment.prices 6061 := ⟨Bundle0757.v5,pk6061,check6061⟩

private noncomputable def pk6062 : Packet EdenMoment.prices 6062 Bundle0757.v6 :=
  witness% EdenMoment.prices 6062 Zone757.valid6 Bundle0757.v6
private theorem check6062 : test 6062 Bundle0757.v6 (EdenMoment.prices 6062) pk6062.result = true := by decide +kernel
theorem ok6062 : Done EdenMoment.prices 6062 := ⟨Bundle0757.v6,pk6062,check6062⟩

private noncomputable def pk6063 : Packet EdenMoment.prices 6063 Bundle0757.v7 :=
  witness% EdenMoment.prices 6063 Zone757.valid7 Bundle0757.v7
private theorem check6063 : test 6063 Bundle0757.v7 (EdenMoment.prices 6063) pk6063.result = true := by decide +kernel
theorem ok6063 : Done EdenMoment.prices 6063 := ⟨Bundle0757.v7,pk6063,check6063⟩
theorem ready : Complete prices 6060 6064 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6060) (EdenMoment.single ok6061)) (EdenMoment.merge (EdenMoment.single ok6062) (EdenMoment.single ok6063)))
end TiltSeg1515
#print axioms TiltSeg1515.ready
