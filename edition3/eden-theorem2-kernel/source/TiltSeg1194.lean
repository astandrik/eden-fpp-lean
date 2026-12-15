import TiltDB
import TiltImport
import Zone0597
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1194

private noncomputable def pk4776 : Packet EdenMoment.prices 4776 Bundle0597.v0 :=
  witness% EdenMoment.prices 4776 Zone597.valid0 Bundle0597.v0
private theorem check4776 : test 4776 Bundle0597.v0 (EdenMoment.prices 4776) pk4776.result = true := by decide +kernel
theorem ok4776 : Done EdenMoment.prices 4776 := ⟨Bundle0597.v0,pk4776,check4776⟩

private noncomputable def pk4777 : Packet EdenMoment.prices 4777 Bundle0597.v1 :=
  witness% EdenMoment.prices 4777 Zone597.valid1 Bundle0597.v1
private theorem check4777 : test 4777 Bundle0597.v1 (EdenMoment.prices 4777) pk4777.result = true := by decide +kernel
theorem ok4777 : Done EdenMoment.prices 4777 := ⟨Bundle0597.v1,pk4777,check4777⟩

private noncomputable def pk4778 : Packet EdenMoment.prices 4778 Bundle0597.v2 :=
  witness% EdenMoment.prices 4778 Zone597.valid2 Bundle0597.v2
private theorem check4778 : test 4778 Bundle0597.v2 (EdenMoment.prices 4778) pk4778.result = true := by decide +kernel
theorem ok4778 : Done EdenMoment.prices 4778 := ⟨Bundle0597.v2,pk4778,check4778⟩

private noncomputable def pk4779 : Packet EdenMoment.prices 4779 Bundle0597.v3 :=
  witness% EdenMoment.prices 4779 Zone597.valid3 Bundle0597.v3
private theorem check4779 : test 4779 Bundle0597.v3 (EdenMoment.prices 4779) pk4779.result = true := by decide +kernel
theorem ok4779 : Done EdenMoment.prices 4779 := ⟨Bundle0597.v3,pk4779,check4779⟩
theorem ready : Complete prices 4776 4780 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4776) (EdenMoment.single ok4777)) (EdenMoment.merge (EdenMoment.single ok4778) (EdenMoment.single ok4779)))
end TiltSeg1194
#print axioms TiltSeg1194.ready
