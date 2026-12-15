import TiltDB
import TiltImport
import Zone0222
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0444

private noncomputable def pk1776 : Packet EdenMoment.prices 1776 Bundle0222.v0 :=
  witness% EdenMoment.prices 1776 Zone222.valid0 Bundle0222.v0
private theorem check1776 : test 1776 Bundle0222.v0 (EdenMoment.prices 1776) pk1776.result = true := by decide +kernel
theorem ok1776 : Done EdenMoment.prices 1776 := ⟨Bundle0222.v0,pk1776,check1776⟩

private noncomputable def pk1777 : Packet EdenMoment.prices 1777 Bundle0222.v1 :=
  witness% EdenMoment.prices 1777 Zone222.valid1 Bundle0222.v1
private theorem check1777 : test 1777 Bundle0222.v1 (EdenMoment.prices 1777) pk1777.result = true := by decide +kernel
theorem ok1777 : Done EdenMoment.prices 1777 := ⟨Bundle0222.v1,pk1777,check1777⟩

private noncomputable def pk1778 : Packet EdenMoment.prices 1778 Bundle0222.v2 :=
  witness% EdenMoment.prices 1778 Zone222.valid2 Bundle0222.v2
private theorem check1778 : test 1778 Bundle0222.v2 (EdenMoment.prices 1778) pk1778.result = true := by decide +kernel
theorem ok1778 : Done EdenMoment.prices 1778 := ⟨Bundle0222.v2,pk1778,check1778⟩

private noncomputable def pk1779 : Packet EdenMoment.prices 1779 Bundle0222.v3 :=
  witness% EdenMoment.prices 1779 Zone222.valid3 Bundle0222.v3
private theorem check1779 : test 1779 Bundle0222.v3 (EdenMoment.prices 1779) pk1779.result = true := by decide +kernel
theorem ok1779 : Done EdenMoment.prices 1779 := ⟨Bundle0222.v3,pk1779,check1779⟩
theorem ready : Complete prices 1776 1780 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1776) (EdenMoment.single ok1777)) (EdenMoment.merge (EdenMoment.single ok1778) (EdenMoment.single ok1779)))
end TiltSeg0444
#print axioms TiltSeg0444.ready
