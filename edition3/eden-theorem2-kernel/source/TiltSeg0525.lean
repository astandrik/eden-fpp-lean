import TiltDB
import TiltImport
import Zone0262
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0525

private noncomputable def pk2100 : Packet EdenMoment.prices 2100 Bundle0262.v4 :=
  witness% EdenMoment.prices 2100 Zone262.valid4 Bundle0262.v4
private theorem check2100 : test 2100 Bundle0262.v4 (EdenMoment.prices 2100) pk2100.result = true := by decide +kernel
theorem ok2100 : Done EdenMoment.prices 2100 := ⟨Bundle0262.v4,pk2100,check2100⟩

private noncomputable def pk2101 : Packet EdenMoment.prices 2101 Bundle0262.v5 :=
  witness% EdenMoment.prices 2101 Zone262.valid5 Bundle0262.v5
private theorem check2101 : test 2101 Bundle0262.v5 (EdenMoment.prices 2101) pk2101.result = true := by decide +kernel
theorem ok2101 : Done EdenMoment.prices 2101 := ⟨Bundle0262.v5,pk2101,check2101⟩

private noncomputable def pk2102 : Packet EdenMoment.prices 2102 Bundle0262.v6 :=
  witness% EdenMoment.prices 2102 Zone262.valid6 Bundle0262.v6
private theorem check2102 : test 2102 Bundle0262.v6 (EdenMoment.prices 2102) pk2102.result = true := by decide +kernel
theorem ok2102 : Done EdenMoment.prices 2102 := ⟨Bundle0262.v6,pk2102,check2102⟩

private noncomputable def pk2103 : Packet EdenMoment.prices 2103 Bundle0262.v7 :=
  witness% EdenMoment.prices 2103 Zone262.valid7 Bundle0262.v7
private theorem check2103 : test 2103 Bundle0262.v7 (EdenMoment.prices 2103) pk2103.result = true := by decide +kernel
theorem ok2103 : Done EdenMoment.prices 2103 := ⟨Bundle0262.v7,pk2103,check2103⟩
theorem ready : Complete prices 2100 2104 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2100) (EdenMoment.single ok2101)) (EdenMoment.merge (EdenMoment.single ok2102) (EdenMoment.single ok2103)))
end TiltSeg0525
#print axioms TiltSeg0525.ready
