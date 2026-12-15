import TiltDB
import TiltImport
import Zone0730
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1460

private noncomputable def pk5840 : Packet EdenMoment.prices 5840 Bundle0730.v0 :=
  witness% EdenMoment.prices 5840 Zone730.valid0 Bundle0730.v0
private theorem check5840 : test 5840 Bundle0730.v0 (EdenMoment.prices 5840) pk5840.result = true := by decide +kernel
theorem ok5840 : Done EdenMoment.prices 5840 := ⟨Bundle0730.v0,pk5840,check5840⟩

private noncomputable def pk5841 : Packet EdenMoment.prices 5841 Bundle0730.v1 :=
  witness% EdenMoment.prices 5841 Zone730.valid1 Bundle0730.v1
private theorem check5841 : test 5841 Bundle0730.v1 (EdenMoment.prices 5841) pk5841.result = true := by decide +kernel
theorem ok5841 : Done EdenMoment.prices 5841 := ⟨Bundle0730.v1,pk5841,check5841⟩

private noncomputable def pk5842 : Packet EdenMoment.prices 5842 Bundle0730.v2 :=
  witness% EdenMoment.prices 5842 Zone730.valid2 Bundle0730.v2
private theorem check5842 : test 5842 Bundle0730.v2 (EdenMoment.prices 5842) pk5842.result = true := by decide +kernel
theorem ok5842 : Done EdenMoment.prices 5842 := ⟨Bundle0730.v2,pk5842,check5842⟩

private noncomputable def pk5843 : Packet EdenMoment.prices 5843 Bundle0730.v3 :=
  witness% EdenMoment.prices 5843 Zone730.valid3 Bundle0730.v3
private theorem check5843 : test 5843 Bundle0730.v3 (EdenMoment.prices 5843) pk5843.result = true := by decide +kernel
theorem ok5843 : Done EdenMoment.prices 5843 := ⟨Bundle0730.v3,pk5843,check5843⟩
theorem ready : Complete prices 5840 5844 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5840) (EdenMoment.single ok5841)) (EdenMoment.merge (EdenMoment.single ok5842) (EdenMoment.single ok5843)))
end TiltSeg1460
#print axioms TiltSeg1460.ready
