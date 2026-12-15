import TiltDB
import TiltImport
import Zone0532
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1065

private noncomputable def pk4260 : Packet EdenMoment.prices 4260 Bundle0532.v4 :=
  witness% EdenMoment.prices 4260 Zone532.valid4 Bundle0532.v4
private theorem check4260 : test 4260 Bundle0532.v4 (EdenMoment.prices 4260) pk4260.result = true := by decide +kernel
theorem ok4260 : Done EdenMoment.prices 4260 := ⟨Bundle0532.v4,pk4260,check4260⟩

private noncomputable def pk4261 : Packet EdenMoment.prices 4261 Bundle0532.v5 :=
  witness% EdenMoment.prices 4261 Zone532.valid5 Bundle0532.v5
private theorem check4261 : test 4261 Bundle0532.v5 (EdenMoment.prices 4261) pk4261.result = true := by decide +kernel
theorem ok4261 : Done EdenMoment.prices 4261 := ⟨Bundle0532.v5,pk4261,check4261⟩

private noncomputable def pk4262 : Packet EdenMoment.prices 4262 Bundle0532.v6 :=
  witness% EdenMoment.prices 4262 Zone532.valid6 Bundle0532.v6
private theorem check4262 : test 4262 Bundle0532.v6 (EdenMoment.prices 4262) pk4262.result = true := by decide +kernel
theorem ok4262 : Done EdenMoment.prices 4262 := ⟨Bundle0532.v6,pk4262,check4262⟩

private noncomputable def pk4263 : Packet EdenMoment.prices 4263 Bundle0532.v7 :=
  witness% EdenMoment.prices 4263 Zone532.valid7 Bundle0532.v7
private theorem check4263 : test 4263 Bundle0532.v7 (EdenMoment.prices 4263) pk4263.result = true := by decide +kernel
theorem ok4263 : Done EdenMoment.prices 4263 := ⟨Bundle0532.v7,pk4263,check4263⟩
theorem ready : Complete prices 4260 4264 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4260) (EdenMoment.single ok4261)) (EdenMoment.merge (EdenMoment.single ok4262) (EdenMoment.single ok4263)))
end TiltSeg1065
#print axioms TiltSeg1065.ready
