import TiltDB
import TiltImport
import Zone0207
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0415

private noncomputable def pk1660 : Packet EdenMoment.prices 1660 Bundle0207.v4 :=
  witness% EdenMoment.prices 1660 Zone207.valid4 Bundle0207.v4
private theorem check1660 : test 1660 Bundle0207.v4 (EdenMoment.prices 1660) pk1660.result = true := by decide +kernel
theorem ok1660 : Done EdenMoment.prices 1660 := ⟨Bundle0207.v4,pk1660,check1660⟩

private noncomputable def pk1661 : Packet EdenMoment.prices 1661 Bundle0207.v5 :=
  witness% EdenMoment.prices 1661 Zone207.valid5 Bundle0207.v5
private theorem check1661 : test 1661 Bundle0207.v5 (EdenMoment.prices 1661) pk1661.result = true := by decide +kernel
theorem ok1661 : Done EdenMoment.prices 1661 := ⟨Bundle0207.v5,pk1661,check1661⟩

private noncomputable def pk1662 : Packet EdenMoment.prices 1662 Bundle0207.v6 :=
  witness% EdenMoment.prices 1662 Zone207.valid6 Bundle0207.v6
private theorem check1662 : test 1662 Bundle0207.v6 (EdenMoment.prices 1662) pk1662.result = true := by decide +kernel
theorem ok1662 : Done EdenMoment.prices 1662 := ⟨Bundle0207.v6,pk1662,check1662⟩

private noncomputable def pk1663 : Packet EdenMoment.prices 1663 Bundle0207.v7 :=
  witness% EdenMoment.prices 1663 Zone207.valid7 Bundle0207.v7
private theorem check1663 : test 1663 Bundle0207.v7 (EdenMoment.prices 1663) pk1663.result = true := by decide +kernel
theorem ok1663 : Done EdenMoment.prices 1663 := ⟨Bundle0207.v7,pk1663,check1663⟩
theorem ready : Complete prices 1660 1664 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1660) (EdenMoment.single ok1661)) (EdenMoment.merge (EdenMoment.single ok1662) (EdenMoment.single ok1663)))
end TiltSeg0415
#print axioms TiltSeg0415.ready
