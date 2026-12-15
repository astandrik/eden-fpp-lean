import TiltDB
import TiltImport
import Zone0105
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0211

private noncomputable def pk844 : Packet EdenMoment.prices 844 Bundle0105.v4 :=
  witness% EdenMoment.prices 844 Zone105.valid4 Bundle0105.v4
private theorem check844 : test 844 Bundle0105.v4 (EdenMoment.prices 844) pk844.result = true := by decide +kernel
theorem ok844 : Done EdenMoment.prices 844 := ⟨Bundle0105.v4,pk844,check844⟩

private noncomputable def pk845 : Packet EdenMoment.prices 845 Bundle0105.v5 :=
  witness% EdenMoment.prices 845 Zone105.valid5 Bundle0105.v5
private theorem check845 : test 845 Bundle0105.v5 (EdenMoment.prices 845) pk845.result = true := by decide +kernel
theorem ok845 : Done EdenMoment.prices 845 := ⟨Bundle0105.v5,pk845,check845⟩

private noncomputable def pk846 : Packet EdenMoment.prices 846 Bundle0105.v6 :=
  witness% EdenMoment.prices 846 Zone105.valid6 Bundle0105.v6
private theorem check846 : test 846 Bundle0105.v6 (EdenMoment.prices 846) pk846.result = true := by decide +kernel
theorem ok846 : Done EdenMoment.prices 846 := ⟨Bundle0105.v6,pk846,check846⟩

private noncomputable def pk847 : Packet EdenMoment.prices 847 Bundle0105.v7 :=
  witness% EdenMoment.prices 847 Zone105.valid7 Bundle0105.v7
private theorem check847 : test 847 Bundle0105.v7 (EdenMoment.prices 847) pk847.result = true := by decide +kernel
theorem ok847 : Done EdenMoment.prices 847 := ⟨Bundle0105.v7,pk847,check847⟩
theorem ready : Complete prices 844 848 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok844) (EdenMoment.single ok845)) (EdenMoment.merge (EdenMoment.single ok846) (EdenMoment.single ok847)))
end TiltSeg0211
#print axioms TiltSeg0211.ready
