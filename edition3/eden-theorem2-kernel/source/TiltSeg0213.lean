import TiltDB
import TiltImport
import Zone0106
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0213

private noncomputable def pk852 : Packet EdenMoment.prices 852 Bundle0106.v4 :=
  witness% EdenMoment.prices 852 Zone106.valid4 Bundle0106.v4
private theorem check852 : test 852 Bundle0106.v4 (EdenMoment.prices 852) pk852.result = true := by decide +kernel
theorem ok852 : Done EdenMoment.prices 852 := ⟨Bundle0106.v4,pk852,check852⟩

private noncomputable def pk853 : Packet EdenMoment.prices 853 Bundle0106.v5 :=
  witness% EdenMoment.prices 853 Zone106.valid5 Bundle0106.v5
private theorem check853 : test 853 Bundle0106.v5 (EdenMoment.prices 853) pk853.result = true := by decide +kernel
theorem ok853 : Done EdenMoment.prices 853 := ⟨Bundle0106.v5,pk853,check853⟩

private noncomputable def pk854 : Packet EdenMoment.prices 854 Bundle0106.v6 :=
  witness% EdenMoment.prices 854 Zone106.valid6 Bundle0106.v6
private theorem check854 : test 854 Bundle0106.v6 (EdenMoment.prices 854) pk854.result = true := by decide +kernel
theorem ok854 : Done EdenMoment.prices 854 := ⟨Bundle0106.v6,pk854,check854⟩

private noncomputable def pk855 : Packet EdenMoment.prices 855 Bundle0106.v7 :=
  witness% EdenMoment.prices 855 Zone106.valid7 Bundle0106.v7
private theorem check855 : test 855 Bundle0106.v7 (EdenMoment.prices 855) pk855.result = true := by decide +kernel
theorem ok855 : Done EdenMoment.prices 855 := ⟨Bundle0106.v7,pk855,check855⟩
theorem ready : Complete prices 852 856 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok852) (EdenMoment.single ok853)) (EdenMoment.merge (EdenMoment.single ok854) (EdenMoment.single ok855)))
end TiltSeg0213
#print axioms TiltSeg0213.ready
