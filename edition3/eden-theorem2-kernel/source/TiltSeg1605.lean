import TiltDB
import TiltImport
import Zone0802
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1605

private noncomputable def pk6420 : Packet EdenMoment.prices 6420 Bundle0802.v4 :=
  witness% EdenMoment.prices 6420 Zone802.valid4 Bundle0802.v4
private theorem check6420 : test 6420 Bundle0802.v4 (EdenMoment.prices 6420) pk6420.result = true := by decide +kernel
theorem ok6420 : Done EdenMoment.prices 6420 := ⟨Bundle0802.v4,pk6420,check6420⟩

private noncomputable def pk6421 : Packet EdenMoment.prices 6421 Bundle0802.v5 :=
  witness% EdenMoment.prices 6421 Zone802.valid5 Bundle0802.v5
private theorem check6421 : test 6421 Bundle0802.v5 (EdenMoment.prices 6421) pk6421.result = true := by decide +kernel
theorem ok6421 : Done EdenMoment.prices 6421 := ⟨Bundle0802.v5,pk6421,check6421⟩

private noncomputable def pk6422 : Packet EdenMoment.prices 6422 Bundle0802.v6 :=
  witness% EdenMoment.prices 6422 Zone802.valid6 Bundle0802.v6
private theorem check6422 : test 6422 Bundle0802.v6 (EdenMoment.prices 6422) pk6422.result = true := by decide +kernel
theorem ok6422 : Done EdenMoment.prices 6422 := ⟨Bundle0802.v6,pk6422,check6422⟩

private noncomputable def pk6423 : Packet EdenMoment.prices 6423 Bundle0802.v7 :=
  witness% EdenMoment.prices 6423 Zone802.valid7 Bundle0802.v7
private theorem check6423 : test 6423 Bundle0802.v7 (EdenMoment.prices 6423) pk6423.result = true := by decide +kernel
theorem ok6423 : Done EdenMoment.prices 6423 := ⟨Bundle0802.v7,pk6423,check6423⟩
theorem ready : Complete prices 6420 6424 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6420) (EdenMoment.single ok6421)) (EdenMoment.merge (EdenMoment.single ok6422) (EdenMoment.single ok6423)))
end TiltSeg1605
#print axioms TiltSeg1605.ready
