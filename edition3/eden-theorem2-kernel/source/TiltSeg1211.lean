import TiltDB
import TiltImport
import Zone0605
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1211

private noncomputable def pk4844 : Packet EdenMoment.prices 4844 Bundle0605.v4 :=
  witness% EdenMoment.prices 4844 Zone605.valid4 Bundle0605.v4
private theorem check4844 : test 4844 Bundle0605.v4 (EdenMoment.prices 4844) pk4844.result = true := by decide +kernel
theorem ok4844 : Done EdenMoment.prices 4844 := ⟨Bundle0605.v4,pk4844,check4844⟩

private noncomputable def pk4845 : Packet EdenMoment.prices 4845 Bundle0605.v5 :=
  witness% EdenMoment.prices 4845 Zone605.valid5 Bundle0605.v5
private theorem check4845 : test 4845 Bundle0605.v5 (EdenMoment.prices 4845) pk4845.result = true := by decide +kernel
theorem ok4845 : Done EdenMoment.prices 4845 := ⟨Bundle0605.v5,pk4845,check4845⟩

private noncomputable def pk4846 : Packet EdenMoment.prices 4846 Bundle0605.v6 :=
  witness% EdenMoment.prices 4846 Zone605.valid6 Bundle0605.v6
private theorem check4846 : test 4846 Bundle0605.v6 (EdenMoment.prices 4846) pk4846.result = true := by decide +kernel
theorem ok4846 : Done EdenMoment.prices 4846 := ⟨Bundle0605.v6,pk4846,check4846⟩

private noncomputable def pk4847 : Packet EdenMoment.prices 4847 Bundle0605.v7 :=
  witness% EdenMoment.prices 4847 Zone605.valid7 Bundle0605.v7
private theorem check4847 : test 4847 Bundle0605.v7 (EdenMoment.prices 4847) pk4847.result = true := by decide +kernel
theorem ok4847 : Done EdenMoment.prices 4847 := ⟨Bundle0605.v7,pk4847,check4847⟩
theorem ready : Complete prices 4844 4848 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4844) (EdenMoment.single ok4845)) (EdenMoment.merge (EdenMoment.single ok4846) (EdenMoment.single ok4847)))
end TiltSeg1211
#print axioms TiltSeg1211.ready
