import TiltDB
import TiltImport
import Zone0637
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1275

private noncomputable def pk5100 : Packet EdenMoment.prices 5100 Bundle0637.v4 :=
  witness% EdenMoment.prices 5100 Zone637.valid4 Bundle0637.v4
private theorem check5100 : test 5100 Bundle0637.v4 (EdenMoment.prices 5100) pk5100.result = true := by decide +kernel
theorem ok5100 : Done EdenMoment.prices 5100 := ⟨Bundle0637.v4,pk5100,check5100⟩

private noncomputable def pk5101 : Packet EdenMoment.prices 5101 Bundle0637.v5 :=
  witness% EdenMoment.prices 5101 Zone637.valid5 Bundle0637.v5
private theorem check5101 : test 5101 Bundle0637.v5 (EdenMoment.prices 5101) pk5101.result = true := by decide +kernel
theorem ok5101 : Done EdenMoment.prices 5101 := ⟨Bundle0637.v5,pk5101,check5101⟩

private noncomputable def pk5102 : Packet EdenMoment.prices 5102 Bundle0637.v6 :=
  witness% EdenMoment.prices 5102 Zone637.valid6 Bundle0637.v6
private theorem check5102 : test 5102 Bundle0637.v6 (EdenMoment.prices 5102) pk5102.result = true := by decide +kernel
theorem ok5102 : Done EdenMoment.prices 5102 := ⟨Bundle0637.v6,pk5102,check5102⟩

private noncomputable def pk5103 : Packet EdenMoment.prices 5103 Bundle0637.v7 :=
  witness% EdenMoment.prices 5103 Zone637.valid7 Bundle0637.v7
private theorem check5103 : test 5103 Bundle0637.v7 (EdenMoment.prices 5103) pk5103.result = true := by decide +kernel
theorem ok5103 : Done EdenMoment.prices 5103 := ⟨Bundle0637.v7,pk5103,check5103⟩
theorem ready : Complete prices 5100 5104 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5100) (EdenMoment.single ok5101)) (EdenMoment.merge (EdenMoment.single ok5102) (EdenMoment.single ok5103)))
end TiltSeg1275
#print axioms TiltSeg1275.ready
