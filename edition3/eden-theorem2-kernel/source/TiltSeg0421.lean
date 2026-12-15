import TiltDB
import TiltImport
import Zone0210
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0421

private noncomputable def pk1684 : Packet EdenMoment.prices 1684 Bundle0210.v4 :=
  witness% EdenMoment.prices 1684 Zone210.valid4 Bundle0210.v4
private theorem check1684 : test 1684 Bundle0210.v4 (EdenMoment.prices 1684) pk1684.result = true := by decide +kernel
theorem ok1684 : Done EdenMoment.prices 1684 := ⟨Bundle0210.v4,pk1684,check1684⟩

private noncomputable def pk1685 : Packet EdenMoment.prices 1685 Bundle0210.v5 :=
  witness% EdenMoment.prices 1685 Zone210.valid5 Bundle0210.v5
private theorem check1685 : test 1685 Bundle0210.v5 (EdenMoment.prices 1685) pk1685.result = true := by decide +kernel
theorem ok1685 : Done EdenMoment.prices 1685 := ⟨Bundle0210.v5,pk1685,check1685⟩

private noncomputable def pk1686 : Packet EdenMoment.prices 1686 Bundle0210.v6 :=
  witness% EdenMoment.prices 1686 Zone210.valid6 Bundle0210.v6
private theorem check1686 : test 1686 Bundle0210.v6 (EdenMoment.prices 1686) pk1686.result = true := by decide +kernel
theorem ok1686 : Done EdenMoment.prices 1686 := ⟨Bundle0210.v6,pk1686,check1686⟩

private noncomputable def pk1687 : Packet EdenMoment.prices 1687 Bundle0210.v7 :=
  witness% EdenMoment.prices 1687 Zone210.valid7 Bundle0210.v7
private theorem check1687 : test 1687 Bundle0210.v7 (EdenMoment.prices 1687) pk1687.result = true := by decide +kernel
theorem ok1687 : Done EdenMoment.prices 1687 := ⟨Bundle0210.v7,pk1687,check1687⟩
theorem ready : Complete prices 1684 1688 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1684) (EdenMoment.single ok1685)) (EdenMoment.merge (EdenMoment.single ok1686) (EdenMoment.single ok1687)))
end TiltSeg0421
#print axioms TiltSeg0421.ready
