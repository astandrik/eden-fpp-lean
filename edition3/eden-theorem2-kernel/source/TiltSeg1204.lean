import TiltDB
import TiltImport
import Zone0602
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1204

private noncomputable def pk4816 : Packet EdenMoment.prices 4816 Bundle0602.v0 :=
  witness% EdenMoment.prices 4816 Zone602.valid0 Bundle0602.v0
private theorem check4816 : test 4816 Bundle0602.v0 (EdenMoment.prices 4816) pk4816.result = true := by decide +kernel
theorem ok4816 : Done EdenMoment.prices 4816 := ⟨Bundle0602.v0,pk4816,check4816⟩

private noncomputable def pk4817 : Packet EdenMoment.prices 4817 Bundle0602.v1 :=
  witness% EdenMoment.prices 4817 Zone602.valid1 Bundle0602.v1
private theorem check4817 : test 4817 Bundle0602.v1 (EdenMoment.prices 4817) pk4817.result = true := by decide +kernel
theorem ok4817 : Done EdenMoment.prices 4817 := ⟨Bundle0602.v1,pk4817,check4817⟩

private noncomputable def pk4818 : Packet EdenMoment.prices 4818 Bundle0602.v2 :=
  witness% EdenMoment.prices 4818 Zone602.valid2 Bundle0602.v2
private theorem check4818 : test 4818 Bundle0602.v2 (EdenMoment.prices 4818) pk4818.result = true := by decide +kernel
theorem ok4818 : Done EdenMoment.prices 4818 := ⟨Bundle0602.v2,pk4818,check4818⟩

private noncomputable def pk4819 : Packet EdenMoment.prices 4819 Bundle0602.v3 :=
  witness% EdenMoment.prices 4819 Zone602.valid3 Bundle0602.v3
private theorem check4819 : test 4819 Bundle0602.v3 (EdenMoment.prices 4819) pk4819.result = true := by decide +kernel
theorem ok4819 : Done EdenMoment.prices 4819 := ⟨Bundle0602.v3,pk4819,check4819⟩
theorem ready : Complete prices 4816 4820 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4816) (EdenMoment.single ok4817)) (EdenMoment.merge (EdenMoment.single ok4818) (EdenMoment.single ok4819)))
end TiltSeg1204
#print axioms TiltSeg1204.ready
