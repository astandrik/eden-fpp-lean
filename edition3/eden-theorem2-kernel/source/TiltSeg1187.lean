import TiltDB
import TiltImport
import Zone0593
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1187

private noncomputable def pk4748 : Packet EdenMoment.prices 4748 Bundle0593.v4 :=
  witness% EdenMoment.prices 4748 Zone593.valid4 Bundle0593.v4
private theorem check4748 : test 4748 Bundle0593.v4 (EdenMoment.prices 4748) pk4748.result = true := by decide +kernel
theorem ok4748 : Done EdenMoment.prices 4748 := ⟨Bundle0593.v4,pk4748,check4748⟩

private noncomputable def pk4749 : Packet EdenMoment.prices 4749 Bundle0593.v5 :=
  witness% EdenMoment.prices 4749 Zone593.valid5 Bundle0593.v5
private theorem check4749 : test 4749 Bundle0593.v5 (EdenMoment.prices 4749) pk4749.result = true := by decide +kernel
theorem ok4749 : Done EdenMoment.prices 4749 := ⟨Bundle0593.v5,pk4749,check4749⟩

private noncomputable def pk4750 : Packet EdenMoment.prices 4750 Bundle0593.v6 :=
  witness% EdenMoment.prices 4750 Zone593.valid6 Bundle0593.v6
private theorem check4750 : test 4750 Bundle0593.v6 (EdenMoment.prices 4750) pk4750.result = true := by decide +kernel
theorem ok4750 : Done EdenMoment.prices 4750 := ⟨Bundle0593.v6,pk4750,check4750⟩

private noncomputable def pk4751 : Packet EdenMoment.prices 4751 Bundle0593.v7 :=
  witness% EdenMoment.prices 4751 Zone593.valid7 Bundle0593.v7
private theorem check4751 : test 4751 Bundle0593.v7 (EdenMoment.prices 4751) pk4751.result = true := by decide +kernel
theorem ok4751 : Done EdenMoment.prices 4751 := ⟨Bundle0593.v7,pk4751,check4751⟩
theorem ready : Complete prices 4748 4752 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4748) (EdenMoment.single ok4749)) (EdenMoment.merge (EdenMoment.single ok4750) (EdenMoment.single ok4751)))
end TiltSeg1187
#print axioms TiltSeg1187.ready
