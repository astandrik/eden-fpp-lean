import TiltDB
import TiltImport
import Zone0606
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1213

private noncomputable def pk4852 : Packet EdenMoment.prices 4852 Bundle0606.v4 :=
  witness% EdenMoment.prices 4852 Zone606.valid4 Bundle0606.v4
private theorem check4852 : test 4852 Bundle0606.v4 (EdenMoment.prices 4852) pk4852.result = true := by decide +kernel
theorem ok4852 : Done EdenMoment.prices 4852 := ⟨Bundle0606.v4,pk4852,check4852⟩

private noncomputable def pk4853 : Packet EdenMoment.prices 4853 Bundle0606.v5 :=
  witness% EdenMoment.prices 4853 Zone606.valid5 Bundle0606.v5
private theorem check4853 : test 4853 Bundle0606.v5 (EdenMoment.prices 4853) pk4853.result = true := by decide +kernel
theorem ok4853 : Done EdenMoment.prices 4853 := ⟨Bundle0606.v5,pk4853,check4853⟩

private noncomputable def pk4854 : Packet EdenMoment.prices 4854 Bundle0606.v6 :=
  witness% EdenMoment.prices 4854 Zone606.valid6 Bundle0606.v6
private theorem check4854 : test 4854 Bundle0606.v6 (EdenMoment.prices 4854) pk4854.result = true := by decide +kernel
theorem ok4854 : Done EdenMoment.prices 4854 := ⟨Bundle0606.v6,pk4854,check4854⟩

private noncomputable def pk4855 : Packet EdenMoment.prices 4855 Bundle0606.v7 :=
  witness% EdenMoment.prices 4855 Zone606.valid7 Bundle0606.v7
private theorem check4855 : test 4855 Bundle0606.v7 (EdenMoment.prices 4855) pk4855.result = true := by decide +kernel
theorem ok4855 : Done EdenMoment.prices 4855 := ⟨Bundle0606.v7,pk4855,check4855⟩
theorem ready : Complete prices 4852 4856 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4852) (EdenMoment.single ok4853)) (EdenMoment.merge (EdenMoment.single ok4854) (EdenMoment.single ok4855)))
end TiltSeg1213
#print axioms TiltSeg1213.ready
