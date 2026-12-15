import TiltDB
import TiltImport
import Zone0730
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1461

private noncomputable def pk5844 : Packet EdenMoment.prices 5844 Bundle0730.v4 :=
  witness% EdenMoment.prices 5844 Zone730.valid4 Bundle0730.v4
private theorem check5844 : test 5844 Bundle0730.v4 (EdenMoment.prices 5844) pk5844.result = true := by decide +kernel
theorem ok5844 : Done EdenMoment.prices 5844 := ⟨Bundle0730.v4,pk5844,check5844⟩

private noncomputable def pk5845 : Packet EdenMoment.prices 5845 Bundle0730.v5 :=
  witness% EdenMoment.prices 5845 Zone730.valid5 Bundle0730.v5
private theorem check5845 : test 5845 Bundle0730.v5 (EdenMoment.prices 5845) pk5845.result = true := by decide +kernel
theorem ok5845 : Done EdenMoment.prices 5845 := ⟨Bundle0730.v5,pk5845,check5845⟩

private noncomputable def pk5846 : Packet EdenMoment.prices 5846 Bundle0730.v6 :=
  witness% EdenMoment.prices 5846 Zone730.valid6 Bundle0730.v6
private theorem check5846 : test 5846 Bundle0730.v6 (EdenMoment.prices 5846) pk5846.result = true := by decide +kernel
theorem ok5846 : Done EdenMoment.prices 5846 := ⟨Bundle0730.v6,pk5846,check5846⟩

private noncomputable def pk5847 : Packet EdenMoment.prices 5847 Bundle0730.v7 :=
  witness% EdenMoment.prices 5847 Zone730.valid7 Bundle0730.v7
private theorem check5847 : test 5847 Bundle0730.v7 (EdenMoment.prices 5847) pk5847.result = true := by decide +kernel
theorem ok5847 : Done EdenMoment.prices 5847 := ⟨Bundle0730.v7,pk5847,check5847⟩
theorem ready : Complete prices 5844 5848 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5844) (EdenMoment.single ok5845)) (EdenMoment.merge (EdenMoment.single ok5846) (EdenMoment.single ok5847)))
end TiltSeg1461
#print axioms TiltSeg1461.ready
