import TiltDB
import TiltImport
import Zone0335
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0670

private noncomputable def pk2680 : Packet EdenMoment.prices 2680 Bundle0335.v0 :=
  witness% EdenMoment.prices 2680 Zone335.valid0 Bundle0335.v0
private theorem check2680 : test 2680 Bundle0335.v0 (EdenMoment.prices 2680) pk2680.result = true := by decide +kernel
theorem ok2680 : Done EdenMoment.prices 2680 := ⟨Bundle0335.v0,pk2680,check2680⟩

private noncomputable def pk2681 : Packet EdenMoment.prices 2681 Bundle0335.v1 :=
  witness% EdenMoment.prices 2681 Zone335.valid1 Bundle0335.v1
private theorem check2681 : test 2681 Bundle0335.v1 (EdenMoment.prices 2681) pk2681.result = true := by decide +kernel
theorem ok2681 : Done EdenMoment.prices 2681 := ⟨Bundle0335.v1,pk2681,check2681⟩

private noncomputable def pk2682 : Packet EdenMoment.prices 2682 Bundle0335.v2 :=
  witness% EdenMoment.prices 2682 Zone335.valid2 Bundle0335.v2
private theorem check2682 : test 2682 Bundle0335.v2 (EdenMoment.prices 2682) pk2682.result = true := by decide +kernel
theorem ok2682 : Done EdenMoment.prices 2682 := ⟨Bundle0335.v2,pk2682,check2682⟩

private noncomputable def pk2683 : Packet EdenMoment.prices 2683 Bundle0335.v3 :=
  witness% EdenMoment.prices 2683 Zone335.valid3 Bundle0335.v3
private theorem check2683 : test 2683 Bundle0335.v3 (EdenMoment.prices 2683) pk2683.result = true := by decide +kernel
theorem ok2683 : Done EdenMoment.prices 2683 := ⟨Bundle0335.v3,pk2683,check2683⟩
theorem ready : Complete prices 2680 2684 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2680) (EdenMoment.single ok2681)) (EdenMoment.merge (EdenMoment.single ok2682) (EdenMoment.single ok2683)))
end TiltSeg0670
#print axioms TiltSeg0670.ready
