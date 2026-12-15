import TiltDB
import TiltImport
import Zone0762
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1525

private noncomputable def pk6100 : Packet EdenMoment.prices 6100 Bundle0762.v4 :=
  witness% EdenMoment.prices 6100 Zone762.valid4 Bundle0762.v4
private theorem check6100 : test 6100 Bundle0762.v4 (EdenMoment.prices 6100) pk6100.result = true := by decide +kernel
theorem ok6100 : Done EdenMoment.prices 6100 := ⟨Bundle0762.v4,pk6100,check6100⟩

private noncomputable def pk6101 : Packet EdenMoment.prices 6101 Bundle0762.v5 :=
  witness% EdenMoment.prices 6101 Zone762.valid5 Bundle0762.v5
private theorem check6101 : test 6101 Bundle0762.v5 (EdenMoment.prices 6101) pk6101.result = true := by decide +kernel
theorem ok6101 : Done EdenMoment.prices 6101 := ⟨Bundle0762.v5,pk6101,check6101⟩

private noncomputable def pk6102 : Packet EdenMoment.prices 6102 Bundle0762.v6 :=
  witness% EdenMoment.prices 6102 Zone762.valid6 Bundle0762.v6
private theorem check6102 : test 6102 Bundle0762.v6 (EdenMoment.prices 6102) pk6102.result = true := by decide +kernel
theorem ok6102 : Done EdenMoment.prices 6102 := ⟨Bundle0762.v6,pk6102,check6102⟩

private noncomputable def pk6103 : Packet EdenMoment.prices 6103 Bundle0762.v7 :=
  witness% EdenMoment.prices 6103 Zone762.valid7 Bundle0762.v7
private theorem check6103 : test 6103 Bundle0762.v7 (EdenMoment.prices 6103) pk6103.result = true := by decide +kernel
theorem ok6103 : Done EdenMoment.prices 6103 := ⟨Bundle0762.v7,pk6103,check6103⟩
theorem ready : Complete prices 6100 6104 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6100) (EdenMoment.single ok6101)) (EdenMoment.merge (EdenMoment.single ok6102) (EdenMoment.single ok6103)))
end TiltSeg1525
#print axioms TiltSeg1525.ready
