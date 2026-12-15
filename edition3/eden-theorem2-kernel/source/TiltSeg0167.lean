import TiltDB
import TiltImport
import Zone0083
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0167

private noncomputable def pk668 : Packet EdenMoment.prices 668 Bundle0083.v4 :=
  witness% EdenMoment.prices 668 Zone83.valid4 Bundle0083.v4
private theorem check668 : test 668 Bundle0083.v4 (EdenMoment.prices 668) pk668.result = true := by decide +kernel
theorem ok668 : Done EdenMoment.prices 668 := ⟨Bundle0083.v4,pk668,check668⟩

private noncomputable def pk669 : Packet EdenMoment.prices 669 Bundle0083.v5 :=
  witness% EdenMoment.prices 669 Zone83.valid5 Bundle0083.v5
private theorem check669 : test 669 Bundle0083.v5 (EdenMoment.prices 669) pk669.result = true := by decide +kernel
theorem ok669 : Done EdenMoment.prices 669 := ⟨Bundle0083.v5,pk669,check669⟩

private noncomputable def pk670 : Packet EdenMoment.prices 670 Bundle0083.v6 :=
  witness% EdenMoment.prices 670 Zone83.valid6 Bundle0083.v6
private theorem check670 : test 670 Bundle0083.v6 (EdenMoment.prices 670) pk670.result = true := by decide +kernel
theorem ok670 : Done EdenMoment.prices 670 := ⟨Bundle0083.v6,pk670,check670⟩

private noncomputable def pk671 : Packet EdenMoment.prices 671 Bundle0083.v7 :=
  witness% EdenMoment.prices 671 Zone83.valid7 Bundle0083.v7
private theorem check671 : test 671 Bundle0083.v7 (EdenMoment.prices 671) pk671.result = true := by decide +kernel
theorem ok671 : Done EdenMoment.prices 671 := ⟨Bundle0083.v7,pk671,check671⟩
theorem ready : Complete prices 668 672 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok668) (EdenMoment.single ok669)) (EdenMoment.merge (EdenMoment.single ok670) (EdenMoment.single ok671)))
end TiltSeg0167
#print axioms TiltSeg0167.ready
