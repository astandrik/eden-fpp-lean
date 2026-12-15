import TiltDB
import TiltImport
import Zone0728
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1456

private noncomputable def pk5824 : Packet EdenMoment.prices 5824 Bundle0728.v0 :=
  witness% EdenMoment.prices 5824 Zone728.valid0 Bundle0728.v0
private theorem check5824 : test 5824 Bundle0728.v0 (EdenMoment.prices 5824) pk5824.result = true := by decide +kernel
theorem ok5824 : Done EdenMoment.prices 5824 := ⟨Bundle0728.v0,pk5824,check5824⟩

private noncomputable def pk5825 : Packet EdenMoment.prices 5825 Bundle0728.v1 :=
  witness% EdenMoment.prices 5825 Zone728.valid1 Bundle0728.v1
private theorem check5825 : test 5825 Bundle0728.v1 (EdenMoment.prices 5825) pk5825.result = true := by decide +kernel
theorem ok5825 : Done EdenMoment.prices 5825 := ⟨Bundle0728.v1,pk5825,check5825⟩

private noncomputable def pk5826 : Packet EdenMoment.prices 5826 Bundle0728.v2 :=
  witness% EdenMoment.prices 5826 Zone728.valid2 Bundle0728.v2
private theorem check5826 : test 5826 Bundle0728.v2 (EdenMoment.prices 5826) pk5826.result = true := by decide +kernel
theorem ok5826 : Done EdenMoment.prices 5826 := ⟨Bundle0728.v2,pk5826,check5826⟩

private noncomputable def pk5827 : Packet EdenMoment.prices 5827 Bundle0728.v3 :=
  witness% EdenMoment.prices 5827 Zone728.valid3 Bundle0728.v3
private theorem check5827 : test 5827 Bundle0728.v3 (EdenMoment.prices 5827) pk5827.result = true := by decide +kernel
theorem ok5827 : Done EdenMoment.prices 5827 := ⟨Bundle0728.v3,pk5827,check5827⟩
theorem ready : Complete prices 5824 5828 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5824) (EdenMoment.single ok5825)) (EdenMoment.merge (EdenMoment.single ok5826) (EdenMoment.single ok5827)))
end TiltSeg1456
#print axioms TiltSeg1456.ready
