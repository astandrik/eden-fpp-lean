import TiltDB
import TiltImport
import Zone0325
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0651

private noncomputable def pk2604 : Packet EdenMoment.prices 2604 Bundle0325.v4 :=
  witness% EdenMoment.prices 2604 Zone325.valid4 Bundle0325.v4
private theorem check2604 : test 2604 Bundle0325.v4 (EdenMoment.prices 2604) pk2604.result = true := by decide +kernel
theorem ok2604 : Done EdenMoment.prices 2604 := ⟨Bundle0325.v4,pk2604,check2604⟩

private noncomputable def pk2605 : Packet EdenMoment.prices 2605 Bundle0325.v5 :=
  witness% EdenMoment.prices 2605 Zone325.valid5 Bundle0325.v5
private theorem check2605 : test 2605 Bundle0325.v5 (EdenMoment.prices 2605) pk2605.result = true := by decide +kernel
theorem ok2605 : Done EdenMoment.prices 2605 := ⟨Bundle0325.v5,pk2605,check2605⟩

private noncomputable def pk2606 : Packet EdenMoment.prices 2606 Bundle0325.v6 :=
  witness% EdenMoment.prices 2606 Zone325.valid6 Bundle0325.v6
private theorem check2606 : test 2606 Bundle0325.v6 (EdenMoment.prices 2606) pk2606.result = true := by decide +kernel
theorem ok2606 : Done EdenMoment.prices 2606 := ⟨Bundle0325.v6,pk2606,check2606⟩

private noncomputable def pk2607 : Packet EdenMoment.prices 2607 Bundle0325.v7 :=
  witness% EdenMoment.prices 2607 Zone325.valid7 Bundle0325.v7
private theorem check2607 : test 2607 Bundle0325.v7 (EdenMoment.prices 2607) pk2607.result = true := by decide +kernel
theorem ok2607 : Done EdenMoment.prices 2607 := ⟨Bundle0325.v7,pk2607,check2607⟩
theorem ready : Complete prices 2604 2608 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2604) (EdenMoment.single ok2605)) (EdenMoment.merge (EdenMoment.single ok2606) (EdenMoment.single ok2607)))
end TiltSeg0651
#print axioms TiltSeg0651.ready
