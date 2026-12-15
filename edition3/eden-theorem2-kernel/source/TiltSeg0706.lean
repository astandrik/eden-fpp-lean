import TiltDB
import TiltImport
import Zone0353
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0706

private noncomputable def pk2824 : Packet EdenMoment.prices 2824 Bundle0353.v0 :=
  witness% EdenMoment.prices 2824 Zone353.valid0 Bundle0353.v0
private theorem check2824 : test 2824 Bundle0353.v0 (EdenMoment.prices 2824) pk2824.result = true := by decide +kernel
theorem ok2824 : Done EdenMoment.prices 2824 := ⟨Bundle0353.v0,pk2824,check2824⟩

private noncomputable def pk2825 : Packet EdenMoment.prices 2825 Bundle0353.v1 :=
  witness% EdenMoment.prices 2825 Zone353.valid1 Bundle0353.v1
private theorem check2825 : test 2825 Bundle0353.v1 (EdenMoment.prices 2825) pk2825.result = true := by decide +kernel
theorem ok2825 : Done EdenMoment.prices 2825 := ⟨Bundle0353.v1,pk2825,check2825⟩

private noncomputable def pk2826 : Packet EdenMoment.prices 2826 Bundle0353.v2 :=
  witness% EdenMoment.prices 2826 Zone353.valid2 Bundle0353.v2
private theorem check2826 : test 2826 Bundle0353.v2 (EdenMoment.prices 2826) pk2826.result = true := by decide +kernel
theorem ok2826 : Done EdenMoment.prices 2826 := ⟨Bundle0353.v2,pk2826,check2826⟩

private noncomputable def pk2827 : Packet EdenMoment.prices 2827 Bundle0353.v3 :=
  witness% EdenMoment.prices 2827 Zone353.valid3 Bundle0353.v3
private theorem check2827 : test 2827 Bundle0353.v3 (EdenMoment.prices 2827) pk2827.result = true := by decide +kernel
theorem ok2827 : Done EdenMoment.prices 2827 := ⟨Bundle0353.v3,pk2827,check2827⟩
theorem ready : Complete prices 2824 2828 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2824) (EdenMoment.single ok2825)) (EdenMoment.merge (EdenMoment.single ok2826) (EdenMoment.single ok2827)))
end TiltSeg0706
#print axioms TiltSeg0706.ready
