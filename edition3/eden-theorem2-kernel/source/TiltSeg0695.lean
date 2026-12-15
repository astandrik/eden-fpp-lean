import TiltDB
import TiltImport
import Zone0347
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0695

private noncomputable def pk2780 : Packet EdenMoment.prices 2780 Bundle0347.v4 :=
  witness% EdenMoment.prices 2780 Zone347.valid4 Bundle0347.v4
private theorem check2780 : test 2780 Bundle0347.v4 (EdenMoment.prices 2780) pk2780.result = true := by decide +kernel
theorem ok2780 : Done EdenMoment.prices 2780 := ⟨Bundle0347.v4,pk2780,check2780⟩

private noncomputable def pk2781 : Packet EdenMoment.prices 2781 Bundle0347.v5 :=
  witness% EdenMoment.prices 2781 Zone347.valid5 Bundle0347.v5
private theorem check2781 : test 2781 Bundle0347.v5 (EdenMoment.prices 2781) pk2781.result = true := by decide +kernel
theorem ok2781 : Done EdenMoment.prices 2781 := ⟨Bundle0347.v5,pk2781,check2781⟩

private noncomputable def pk2782 : Packet EdenMoment.prices 2782 Bundle0347.v6 :=
  witness% EdenMoment.prices 2782 Zone347.valid6 Bundle0347.v6
private theorem check2782 : test 2782 Bundle0347.v6 (EdenMoment.prices 2782) pk2782.result = true := by decide +kernel
theorem ok2782 : Done EdenMoment.prices 2782 := ⟨Bundle0347.v6,pk2782,check2782⟩

private noncomputable def pk2783 : Packet EdenMoment.prices 2783 Bundle0347.v7 :=
  witness% EdenMoment.prices 2783 Zone347.valid7 Bundle0347.v7
private theorem check2783 : test 2783 Bundle0347.v7 (EdenMoment.prices 2783) pk2783.result = true := by decide +kernel
theorem ok2783 : Done EdenMoment.prices 2783 := ⟨Bundle0347.v7,pk2783,check2783⟩
theorem ready : Complete prices 2780 2784 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2780) (EdenMoment.single ok2781)) (EdenMoment.merge (EdenMoment.single ok2782) (EdenMoment.single ok2783)))
end TiltSeg0695
#print axioms TiltSeg0695.ready
