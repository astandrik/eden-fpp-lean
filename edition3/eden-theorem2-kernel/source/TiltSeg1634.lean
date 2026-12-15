import TiltDB
import TiltImport
import Zone0817
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1634

private noncomputable def pk6536 : Packet EdenMoment.prices 6536 Bundle0817.v0 :=
  witness% EdenMoment.prices 6536 Zone817.valid0 Bundle0817.v0
private theorem check6536 : test 6536 Bundle0817.v0 (EdenMoment.prices 6536) pk6536.result = true := by decide +kernel
theorem ok6536 : Done EdenMoment.prices 6536 := ⟨Bundle0817.v0,pk6536,check6536⟩

private noncomputable def pk6537 : Packet EdenMoment.prices 6537 Bundle0817.v1 :=
  witness% EdenMoment.prices 6537 Zone817.valid1 Bundle0817.v1
private theorem check6537 : test 6537 Bundle0817.v1 (EdenMoment.prices 6537) pk6537.result = true := by decide +kernel
theorem ok6537 : Done EdenMoment.prices 6537 := ⟨Bundle0817.v1,pk6537,check6537⟩

private noncomputable def pk6538 : Packet EdenMoment.prices 6538 Bundle0817.v2 :=
  witness% EdenMoment.prices 6538 Zone817.valid2 Bundle0817.v2
private theorem check6538 : test 6538 Bundle0817.v2 (EdenMoment.prices 6538) pk6538.result = true := by decide +kernel
theorem ok6538 : Done EdenMoment.prices 6538 := ⟨Bundle0817.v2,pk6538,check6538⟩

private noncomputable def pk6539 : Packet EdenMoment.prices 6539 Bundle0817.v3 :=
  witness% EdenMoment.prices 6539 Zone817.valid3 Bundle0817.v3
private theorem check6539 : test 6539 Bundle0817.v3 (EdenMoment.prices 6539) pk6539.result = true := by decide +kernel
theorem ok6539 : Done EdenMoment.prices 6539 := ⟨Bundle0817.v3,pk6539,check6539⟩
theorem ready : Complete prices 6536 6540 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6536) (EdenMoment.single ok6537)) (EdenMoment.merge (EdenMoment.single ok6538) (EdenMoment.single ok6539)))
end TiltSeg1634
#print axioms TiltSeg1634.ready
