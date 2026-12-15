import TiltDB
import TiltImport
import Zone0097
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0195

private noncomputable def pk780 : Packet EdenMoment.prices 780 Bundle0097.v4 :=
  witness% EdenMoment.prices 780 Zone97.valid4 Bundle0097.v4
private theorem check780 : test 780 Bundle0097.v4 (EdenMoment.prices 780) pk780.result = true := by decide +kernel
theorem ok780 : Done EdenMoment.prices 780 := ⟨Bundle0097.v4,pk780,check780⟩

private noncomputable def pk781 : Packet EdenMoment.prices 781 Bundle0097.v5 :=
  witness% EdenMoment.prices 781 Zone97.valid5 Bundle0097.v5
private theorem check781 : test 781 Bundle0097.v5 (EdenMoment.prices 781) pk781.result = true := by decide +kernel
theorem ok781 : Done EdenMoment.prices 781 := ⟨Bundle0097.v5,pk781,check781⟩

private noncomputable def pk782 : Packet EdenMoment.prices 782 Bundle0097.v6 :=
  witness% EdenMoment.prices 782 Zone97.valid6 Bundle0097.v6
private theorem check782 : test 782 Bundle0097.v6 (EdenMoment.prices 782) pk782.result = true := by decide +kernel
theorem ok782 : Done EdenMoment.prices 782 := ⟨Bundle0097.v6,pk782,check782⟩

private noncomputable def pk783 : Packet EdenMoment.prices 783 Bundle0097.v7 :=
  witness% EdenMoment.prices 783 Zone97.valid7 Bundle0097.v7
private theorem check783 : test 783 Bundle0097.v7 (EdenMoment.prices 783) pk783.result = true := by decide +kernel
theorem ok783 : Done EdenMoment.prices 783 := ⟨Bundle0097.v7,pk783,check783⟩
theorem ready : Complete prices 780 784 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok780) (EdenMoment.single ok781)) (EdenMoment.merge (EdenMoment.single ok782) (EdenMoment.single ok783)))
end TiltSeg0195
#print axioms TiltSeg0195.ready
