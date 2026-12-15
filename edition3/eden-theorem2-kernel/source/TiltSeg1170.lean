import TiltDB
import TiltImport
import Zone0585
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1170

private noncomputable def pk4680 : Packet EdenMoment.prices 4680 Bundle0585.v0 :=
  witness% EdenMoment.prices 4680 Zone585.valid0 Bundle0585.v0
private theorem check4680 : test 4680 Bundle0585.v0 (EdenMoment.prices 4680) pk4680.result = true := by decide +kernel
theorem ok4680 : Done EdenMoment.prices 4680 := ⟨Bundle0585.v0,pk4680,check4680⟩

private noncomputable def pk4681 : Packet EdenMoment.prices 4681 Bundle0585.v1 :=
  witness% EdenMoment.prices 4681 Zone585.valid1 Bundle0585.v1
private theorem check4681 : test 4681 Bundle0585.v1 (EdenMoment.prices 4681) pk4681.result = true := by decide +kernel
theorem ok4681 : Done EdenMoment.prices 4681 := ⟨Bundle0585.v1,pk4681,check4681⟩

private noncomputable def pk4682 : Packet EdenMoment.prices 4682 Bundle0585.v2 :=
  witness% EdenMoment.prices 4682 Zone585.valid2 Bundle0585.v2
private theorem check4682 : test 4682 Bundle0585.v2 (EdenMoment.prices 4682) pk4682.result = true := by decide +kernel
theorem ok4682 : Done EdenMoment.prices 4682 := ⟨Bundle0585.v2,pk4682,check4682⟩

private noncomputable def pk4683 : Packet EdenMoment.prices 4683 Bundle0585.v3 :=
  witness% EdenMoment.prices 4683 Zone585.valid3 Bundle0585.v3
private theorem check4683 : test 4683 Bundle0585.v3 (EdenMoment.prices 4683) pk4683.result = true := by decide +kernel
theorem ok4683 : Done EdenMoment.prices 4683 := ⟨Bundle0585.v3,pk4683,check4683⟩
theorem ready : Complete prices 4680 4684 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4680) (EdenMoment.single ok4681)) (EdenMoment.merge (EdenMoment.single ok4682) (EdenMoment.single ok4683)))
end TiltSeg1170
#print axioms TiltSeg1170.ready
