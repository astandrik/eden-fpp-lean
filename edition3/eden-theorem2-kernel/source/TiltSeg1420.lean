import TiltDB
import TiltImport
import Zone0710
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1420

private noncomputable def pk5680 : Packet EdenMoment.prices 5680 Bundle0710.v0 :=
  witness% EdenMoment.prices 5680 Zone710.valid0 Bundle0710.v0
private theorem check5680 : test 5680 Bundle0710.v0 (EdenMoment.prices 5680) pk5680.result = true := by decide +kernel
theorem ok5680 : Done EdenMoment.prices 5680 := ⟨Bundle0710.v0,pk5680,check5680⟩

private noncomputable def pk5681 : Packet EdenMoment.prices 5681 Bundle0710.v1 :=
  witness% EdenMoment.prices 5681 Zone710.valid1 Bundle0710.v1
private theorem check5681 : test 5681 Bundle0710.v1 (EdenMoment.prices 5681) pk5681.result = true := by decide +kernel
theorem ok5681 : Done EdenMoment.prices 5681 := ⟨Bundle0710.v1,pk5681,check5681⟩

private noncomputable def pk5682 : Packet EdenMoment.prices 5682 Bundle0710.v2 :=
  witness% EdenMoment.prices 5682 Zone710.valid2 Bundle0710.v2
private theorem check5682 : test 5682 Bundle0710.v2 (EdenMoment.prices 5682) pk5682.result = true := by decide +kernel
theorem ok5682 : Done EdenMoment.prices 5682 := ⟨Bundle0710.v2,pk5682,check5682⟩

private noncomputable def pk5683 : Packet EdenMoment.prices 5683 Bundle0710.v3 :=
  witness% EdenMoment.prices 5683 Zone710.valid3 Bundle0710.v3
private theorem check5683 : test 5683 Bundle0710.v3 (EdenMoment.prices 5683) pk5683.result = true := by decide +kernel
theorem ok5683 : Done EdenMoment.prices 5683 := ⟨Bundle0710.v3,pk5683,check5683⟩
theorem ready : Complete prices 5680 5684 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5680) (EdenMoment.single ok5681)) (EdenMoment.merge (EdenMoment.single ok5682) (EdenMoment.single ok5683)))
end TiltSeg1420
#print axioms TiltSeg1420.ready
