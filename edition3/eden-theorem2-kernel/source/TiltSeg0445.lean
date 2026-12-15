import TiltDB
import TiltImport
import Zone0222
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0445

private noncomputable def pk1780 : Packet EdenMoment.prices 1780 Bundle0222.v4 :=
  witness% EdenMoment.prices 1780 Zone222.valid4 Bundle0222.v4
private theorem check1780 : test 1780 Bundle0222.v4 (EdenMoment.prices 1780) pk1780.result = true := by decide +kernel
theorem ok1780 : Done EdenMoment.prices 1780 := ⟨Bundle0222.v4,pk1780,check1780⟩

private noncomputable def pk1781 : Packet EdenMoment.prices 1781 Bundle0222.v5 :=
  witness% EdenMoment.prices 1781 Zone222.valid5 Bundle0222.v5
private theorem check1781 : test 1781 Bundle0222.v5 (EdenMoment.prices 1781) pk1781.result = true := by decide +kernel
theorem ok1781 : Done EdenMoment.prices 1781 := ⟨Bundle0222.v5,pk1781,check1781⟩

private noncomputable def pk1782 : Packet EdenMoment.prices 1782 Bundle0222.v6 :=
  witness% EdenMoment.prices 1782 Zone222.valid6 Bundle0222.v6
private theorem check1782 : test 1782 Bundle0222.v6 (EdenMoment.prices 1782) pk1782.result = true := by decide +kernel
theorem ok1782 : Done EdenMoment.prices 1782 := ⟨Bundle0222.v6,pk1782,check1782⟩

private noncomputable def pk1783 : Packet EdenMoment.prices 1783 Bundle0222.v7 :=
  witness% EdenMoment.prices 1783 Zone222.valid7 Bundle0222.v7
private theorem check1783 : test 1783 Bundle0222.v7 (EdenMoment.prices 1783) pk1783.result = true := by decide +kernel
theorem ok1783 : Done EdenMoment.prices 1783 := ⟨Bundle0222.v7,pk1783,check1783⟩
theorem ready : Complete prices 1780 1784 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1780) (EdenMoment.single ok1781)) (EdenMoment.merge (EdenMoment.single ok1782) (EdenMoment.single ok1783)))
end TiltSeg0445
#print axioms TiltSeg0445.ready
