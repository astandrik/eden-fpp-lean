import TiltDB
import TiltImport
import Zone0597
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1195

private noncomputable def pk4780 : Packet EdenMoment.prices 4780 Bundle0597.v4 :=
  witness% EdenMoment.prices 4780 Zone597.valid4 Bundle0597.v4
private theorem check4780 : test 4780 Bundle0597.v4 (EdenMoment.prices 4780) pk4780.result = true := by decide +kernel
theorem ok4780 : Done EdenMoment.prices 4780 := ⟨Bundle0597.v4,pk4780,check4780⟩

private noncomputable def pk4781 : Packet EdenMoment.prices 4781 Bundle0597.v5 :=
  witness% EdenMoment.prices 4781 Zone597.valid5 Bundle0597.v5
private theorem check4781 : test 4781 Bundle0597.v5 (EdenMoment.prices 4781) pk4781.result = true := by decide +kernel
theorem ok4781 : Done EdenMoment.prices 4781 := ⟨Bundle0597.v5,pk4781,check4781⟩

private noncomputable def pk4782 : Packet EdenMoment.prices 4782 Bundle0597.v6 :=
  witness% EdenMoment.prices 4782 Zone597.valid6 Bundle0597.v6
private theorem check4782 : test 4782 Bundle0597.v6 (EdenMoment.prices 4782) pk4782.result = true := by decide +kernel
theorem ok4782 : Done EdenMoment.prices 4782 := ⟨Bundle0597.v6,pk4782,check4782⟩

private noncomputable def pk4783 : Packet EdenMoment.prices 4783 Bundle0597.v7 :=
  witness% EdenMoment.prices 4783 Zone597.valid7 Bundle0597.v7
private theorem check4783 : test 4783 Bundle0597.v7 (EdenMoment.prices 4783) pk4783.result = true := by decide +kernel
theorem ok4783 : Done EdenMoment.prices 4783 := ⟨Bundle0597.v7,pk4783,check4783⟩
theorem ready : Complete prices 4780 4784 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4780) (EdenMoment.single ok4781)) (EdenMoment.merge (EdenMoment.single ok4782) (EdenMoment.single ok4783)))
end TiltSeg1195
#print axioms TiltSeg1195.ready
