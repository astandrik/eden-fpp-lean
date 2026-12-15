import TiltDB
import TiltImport
import Zone0211
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0423

private noncomputable def pk1692 : Packet EdenMoment.prices 1692 Bundle0211.v4 :=
  witness% EdenMoment.prices 1692 Zone211.valid4 Bundle0211.v4
private theorem check1692 : test 1692 Bundle0211.v4 (EdenMoment.prices 1692) pk1692.result = true := by decide +kernel
theorem ok1692 : Done EdenMoment.prices 1692 := ⟨Bundle0211.v4,pk1692,check1692⟩

private noncomputable def pk1693 : Packet EdenMoment.prices 1693 Bundle0211.v5 :=
  witness% EdenMoment.prices 1693 Zone211.valid5 Bundle0211.v5
private theorem check1693 : test 1693 Bundle0211.v5 (EdenMoment.prices 1693) pk1693.result = true := by decide +kernel
theorem ok1693 : Done EdenMoment.prices 1693 := ⟨Bundle0211.v5,pk1693,check1693⟩

private noncomputable def pk1694 : Packet EdenMoment.prices 1694 Bundle0211.v6 :=
  witness% EdenMoment.prices 1694 Zone211.valid6 Bundle0211.v6
private theorem check1694 : test 1694 Bundle0211.v6 (EdenMoment.prices 1694) pk1694.result = true := by decide +kernel
theorem ok1694 : Done EdenMoment.prices 1694 := ⟨Bundle0211.v6,pk1694,check1694⟩

private noncomputable def pk1695 : Packet EdenMoment.prices 1695 Bundle0211.v7 :=
  witness% EdenMoment.prices 1695 Zone211.valid7 Bundle0211.v7
private theorem check1695 : test 1695 Bundle0211.v7 (EdenMoment.prices 1695) pk1695.result = true := by decide +kernel
theorem ok1695 : Done EdenMoment.prices 1695 := ⟨Bundle0211.v7,pk1695,check1695⟩
theorem ready : Complete prices 1692 1696 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1692) (EdenMoment.single ok1693)) (EdenMoment.merge (EdenMoment.single ok1694) (EdenMoment.single ok1695)))
end TiltSeg0423
#print axioms TiltSeg0423.ready
